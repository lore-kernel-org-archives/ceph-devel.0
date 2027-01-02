Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864629;
	b=Bb9btYjBOENMFbb1d+YLd+pVdboJ5VxXpEk0q1x8C0MANCopug5TJjIw93U3Kxu3FDUe
	 oExuyOL7MHXP4DmfnPoMtAYzB8/o4CHea23Di5+v7L1le1nEPD/+XSfcI35UJ37iox3cK
	 9QswTaKKYIC+7YwbBkE+/fmrpGX3RFNUzHKQg0O4qJUFTwcnxfVAubzShTkk50hCXuc7s
	 /SieR+Ft7UJzB1isjjwZzEKFckqM3rFpMQxHcz555E9k4fcBcWhz3XBi+TUDHdPBnHbee
	 a0GuJH5UJiQVW4NHQfze9Ojo16Dij/6CfQEld26Fw2SJFcYRQm2XOqTCTsh0RXl5D6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864629;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WL94CoGfmh3cwQF/s8rLFjNUgxmOOLNBZAm9JIV7ivc=;
	b=tCwl0Npor50THB5ui4fXavNwMiK5IsmF1w3p5VU4HlCEV/hQY8lUXjMx5kh1Kp8/lQxR
	 2E3kZbj0L9F2c2dt2k+Rykyfp3yDkZIvktZsvONXupuiElpLNgTHZlbCbv6scfhKKH2jS
	 rZt8k+rDoFg4ktwIGDgq4MM3bTyZ+dBpqsH7dw4l22F+hYG4fOOsh0NsnLgeFrk6T/qg3
	 H+pPVs6QBvtNwBe7YFTg0jvWkHai7D+Cl9FfHrAUE06NsWAgnES1ZEyrY8Daj1cbKXcPI
	 T+Nj+ZEqMos4EtlHuUZYRZwGE2G32ilkKKL8Auez6oU5Cqo9/FyXm5589PtzK1Ailxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZvyWbJ/2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68239606A31F;
	Sat,  2 Jan 2027 04:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvyWbJ/2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864629;
	b=M4eEA2nZaWydiaZd8CmjjRhHk00Qb17/7BIMFZb0HJGFR4ltSX1qY8/hTslJd7LiPr7M
	 mD1QErlRAANFOVCo0XQ3wUwvVt7TigLMgO/o3Xh2sI7egr7GhrPWQoPKEv/4kg5/VnX3G
	 QyQcUzr1uF4nIlonCuvDbAdA4uEyb6tLghAoLTnM8fyARVRFc+GTcPRIrTjeb0SnwQ92G
	 3Jdyk+WGCKX43Be6QLsLv540g44bVM6I47WJeHC1xDNWUZsznbO+5EqDJ/raFWre5XSXj
	 WIJ7UaeXG1AkVzxwcxqZdDI7OyKxpcgi6mG7cOtFLBiai+Hf7kZ3y1kDgxoQQgTQO1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864629;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WL94CoGfmh3cwQF/s8rLFjNUgxmOOLNBZAm9JIV7ivc=;
	b=sXmXOhG1kU+NmugfKr8+Iw7u4bTtFekeflVMeuicklOPh8QEHKxYN+lolkqE1qNlpv86
	 9vrGXiYFBEfLm1OrDcexaM8JSJ66sR6aY30vXJoKa8p4KAmU8rVZ3dOZn0ia72YTe3Quu
	 9DiyG6SJCfSljPXkw8QxTPPv2TXXWIXsMYLorLTBjYqGrM0BEwFiXLmbZr/lJUxOq2+Cx
	 3ml9rt6k2C+VgptddrFpIAJQ+wk2IGW/7Tpe5YDxIfjhTobigahFdkdNVJcLBv+yGNXsF
	 4+m+/GsVqdlIhUKtdIVPTxE5k8OhPW8IUjeDzfUEk83IgLC2pNizxLLnAGNZF2xHrCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 79D1F1F000C4;
	Sat,  2 Jan 2027 04:37:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864628;
	bh=WL94CoGfmh3cwQF/s8rLFjNUgxmOOLNBZAm9JIV7ivc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ZvyWbJ/22PSl/zFkQvIPjt/B3sh74LKzoq1DdTab/C9v5iLwEaWlh6U4jp9cga/2u
	 fiADYvCFhnF212W+TMNpWNVopJ7ank6t0VyIQzliP2LDS8+9oJ3MJTJxTh73ZmqR4a
	 FJ7QKwwoRwmt7+i/6BKo7Jg4L8JkTny63I5+jMIojQXhZ1WGhrv74wvtdGNkE7XIIR
	 9Sxty7RIvCdUYhiBjkZdPtCc9wPiXzjcmxPS3KhmA3oyVkj9X9zrkgF4SdCnSZtjM3
	 BuKia5hs5jvAFnu71qaSCkxKlvKdv17g5VSNjqFIi20jGETU6qxN86sT/MI4EYPdNG
	 qnZBm2NfGqWxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 059455944C;
	Sat,  2 Jan 2027 04:37:08 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v2 0/2] ceph: don't treat every LSM as one that uses
 security xattrs
Date: Sat, 02 Jan 2027 05:36:59 +0100
Message-Id: <20270102-ceph-security-xattr-wanted-v2-0-6c0a568374c3@clyso.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQ6CMBAAv0L27Jq2okZP/MNwqGUra5SSbkEI4
 e8CfsDjJJOZCYQik8A1myBSz8KhWcDsMnC1bR6EXC0MRpmTNgeFjtoahVwXOY042JQifmyTqEJ
 7OVbOK2u88rAE2kiehy1+K38s3f1JLq3F1ahZUojjdu/16v016jVq9Npoq3KbU34u3GuUsHfhD
 eU8z18ihF2p1gAAAA==
X-Change-ID: 20261230-ceph-security-xattr-wanted-a95dcf0a2f0f
To: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
 "Serge E. Hallyn" <serge@hallyn.com>, 
 Stephen Smalley <stephen.smalley.work@gmail.com>, 
 Casey Schaufler <casey@schaufler-ca.com>, Ilya Dryomov <idryomov@gmail.com>, 
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: =?utf-8?q?Ondrej_Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>, 
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 ceph-devel@vger.kernel.org, linux-security-module@vger.kernel.org, 
 selinux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, Zhipeng Li <qiuxinyidian@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864626; l=2095;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=O/CLpE9/U00wHuChttVh8yJ3TRLyiH2k2xcf01PO74Y=;
 b=5m8MuiT0xjH1mxEInwS+mJR61jQ/gn5+CttJug6th2rcX8PSxGGIWicU7ELZx4qFZPEvUqEMz
 8JbXkzwGJcFAKNFTXUUxvPDXg6NnlbJVf3wlNmUiYzAHCfBs672zh6L
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

Ceph takes a set inode->i_security as "an enabled LSM reads an xattr of
the inode in d_instantiate()" and then avoids instantiating dentries in
readdir, as that getxattr could deadlock. Landlock, the BPF LSM and
IMA/EVM set i_security too, without reading an xattr there, so this hits
most kernels with an LSM enabled, and makes "ls -l" slow.

This was found with "ls -lta" on a directory that another client had just
filled, on Ceph 18.2.8: 34 seconds for 1200 files with Landlock enabled,
less than a second with v1, which makes the same decision as this version.

Patch 1 lets an LSM say that it reads inode xattrs in d_instantiate() and
adds a helper for filesystems to ask for it, patch 2 uses it in ceph.

An LSM that isn't in the tree and reads its own security xattr in
d_instantiate() has to set the new flag to stay covered by ceph's
workaround for the deadlock.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Changes in v2:
- Don't name SELinux and Smack in ceph: add a flag that the LSMs set and
  security_d_instantiate_xattr() to the LSM framework (Paul Moore).
  blob_sizes.lbs_xattr_count, as suggested, is also set by EVM and the
  BPF LSM, which don't read xattrs in d_instantiate().
- Mention IMA/EVM, measure again on ceph main.
- Link to v1: https://patch.msgid.link/20261230-ceph-security-xattr-wanted-v1-1-f121a04a4e47@clyso.com

---
Xiubo Li (2):
      lsm: tell filesystems if d_instantiate() reads inode xattrs
      ceph: don't treat every LSM as one that uses security xattrs

 fs/ceph/xattr.c            | 10 ++++++++--
 include/linux/lsm_hooks.h  |  2 ++
 include/linux/security.h   |  6 ++++++
 security/lsm.h             |  3 +++
 security/lsm_init.c        |  3 +++
 security/security.c        | 18 ++++++++++++++++++
 security/selinux/hooks.c   |  3 ++-
 security/smack/smack_lsm.c |  3 ++-
 8 files changed, 44 insertions(+), 4 deletions(-)
---
base-commit: bdf85c3de6e273e7b5b17d71076ffaaeeb61f16a
change-id: 20261230-ceph-security-xattr-wanted-a95dcf0a2f0f

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


