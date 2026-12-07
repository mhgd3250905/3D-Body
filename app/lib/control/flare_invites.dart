enum InviteResult {
  active,
  pending,
  inactive,
  invalid,
  alreadyMember,
  alreadyRedeemed,
  activeInvite,
  rateLimited,
  unavailable,
}

typedef InviteReply = ({InviteResult result, DateTime? expiresAt});

abstract interface class MembershipInvites {
  Future<InviteReply> redeem(String appUserId, String code);
  Future<InviteReply> status(String appUserId);
  void close();
}
