const pool = require('../config/database');

class Tournament {
  static async create(tournamentData) {
    const {
      name,
      game,
      dateTime,
      maxParticipants,
      entryFee,
      description,
      firstPlace,
      secondPlace,
      thirdPlace,
      manOfMatch,
      qrPhoto,
      createdBy
    } = tournamentData;

    const query = `
      INSERT INTO tournaments 
      (name, game, date_time, max_participants, entry_fee, description, first_place, second_place, third_place, man_of_match, qr_photo, created_by)
      VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    `;

    const [result] = await pool.execute(query, [
      name,
      game,
      dateTime,
      maxParticipants,
      entryFee,
      description,
      firstPlace,
      secondPlace,
      thirdPlace,
      manOfMatch,
      qrPhoto,
      createdBy
    ]);

    return result;
  }

  static async getAll() {
    const query = 'SELECT * FROM tournaments ORDER BY date_time DESC';
    const [rows] = await pool.execute(query);
    
    // Convert Buffer fields to strings
    return rows.map(tournament => {
      const qrPhotoValue = tournament.qr_photo || tournament.Qr_photo;
      if (qrPhotoValue && Buffer.isBuffer(qrPhotoValue)) {
        tournament.qr_photo = qrPhotoValue.toString('utf8');
        delete tournament.Qr_photo;
      }
      return tournament;
    });
  }

  static async getById(tournamentId) {
    const query = 'SELECT * FROM tournaments WHERE id = ?';
    const [rows] = await pool.execute(query, [tournamentId]);
    if (!rows[0]) return null;
    
    // Convert Buffer fields to strings
    const tournament = rows[0];
    // Fix case-sensitivity issue - field might come as Qr_photo or qr_photo
    const qrPhotoValue = tournament.qr_photo || tournament.Qr_photo;
    if (qrPhotoValue && Buffer.isBuffer(qrPhotoValue)) {
      tournament.qr_photo = qrPhotoValue.toString('utf8');
      // Remove the incorrectly-cased field 
      delete tournament.Qr_photo;
    }
    return tournament;
  }

  static async update(tournamentId, tournamentData) {
    const {
      name,
      game,
      dateTime,
      maxParticipants,
      entryFee,
      description,
      firstPlace,
      secondPlace,
      thirdPlace,
      manOfMatch,
      qrPhoto
    } = tournamentData;

    const query = `
      UPDATE tournaments 
      SET name = ?, game = ?, date_time = ?, max_participants = ?, entry_fee = ?, 
          description = ?, first_place = ?, second_place = ?, third_place = ?, man_of_match = ?, qr_photo = ?
      WHERE id = ?
    `;

    const [result] = await pool.execute(query, [
      name,
      game,
      dateTime,
      maxParticipants,
      entryFee,
      description,
      firstPlace,
      secondPlace,
      thirdPlace,
      manOfMatch,
      qrPhoto,
      tournamentId
    ]);

    return result;
  }

  static async delete(tournamentId) {
    const query = 'DELETE FROM tournaments WHERE id = ?';
    const [result] = await pool.execute(query, [tournamentId]);
    return result;
  }

  static async getByCreator(userId) {
    const query = 'SELECT * FROM tournaments WHERE created_by = ? ORDER BY date_time DESC';
    const [rows] = await pool.execute(query, [userId]);
    
    // Convert Buffer fields to strings
    return rows.map(tournament => {
      const qrPhotoValue = tournament.qr_photo || tournament.Qr_photo;
      if (qrPhotoValue && Buffer.isBuffer(qrPhotoValue)) {
        tournament.qr_photo = qrPhotoValue.toString('utf8');
        delete tournament.Qr_photo;
      }
      return tournament;
    });
  }

  static async addParticipant(tournamentId, userId) {
    const query = 'INSERT INTO tournament_participants (tournament_id, user_id) VALUES (?, ?)';
    const [result] = await pool.execute(query, [tournamentId, userId]);
    return result;
  }

  static async addParticipantWithTeam(tournamentId, userId, teamData) {
    const { teamName, players, payment, agreedTerms } = teamData;
    const query = `
      INSERT INTO tournament_participants 
      (tournament_id, user_id, team_name, players_data, payment_data, agreed_terms)
      VALUES (?, ?, ?, ?, ?, ?)
    `;
    const [result] = await pool.execute(query, [
      tournamentId,
      userId,
      teamName,
      JSON.stringify(players),
      JSON.stringify(payment),
      agreedTerms ? 1 : 0
    ]);
    return result;
  }
}

module.exports = Tournament;
