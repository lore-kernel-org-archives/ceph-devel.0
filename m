Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796332262;
	b=HKpoqfsB2sqmol7Sfz8Oo9qZoUXht9kGZsdagF3+C/QsV/7smw+4Ye6nz1pu+mjOI4qO
	 dCJspV4ItSOVMi29Jky289wOQiWOJGzt2J+okohEB8FEDeRGM74BcHiRYnrH6zeYT591P
	 qCtc8fjmhBXGfO82ElECKMWWr4XkMEpj+5KV2cgn8UwTVuOqwmIwCY/BeF1t1PhSqhVDa
	 gxc9vWH4aG2k0xcmk4YnqM7J3+cfi6NDA4tNou5AEgtbvFXBdSeEFHLZ5yH6oiJugQuQy
	 sjt/cDfL4ZHNGE95ZDzJ7u4YTSHKRxdPD+euNpF98E+Q0D9s2jm7pkZCTlHD6W4Y2Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332262;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HxOebBqhKwaus/QLg1R8iU2+8wCkBRX/CAOQ6zmC9fI=;
	b=UR2rdq8MDatYbjJV1Htl2xP3DII4J22q6JD89LunuRK9YTEKHDW8hNpGhA+M2ZBh3uE5
	 tjoLu36UzZhuWH5G8frXjXT4TdMsMUtb1nQRXV/FQfqNlXe+VKhW65rHFTG1QSFljgp90
	 P0Mpf39cIEcg7z3EjNLDgM0Rfg+9okJEDGfgDyxs1YNPjZRv4ScP/phF5D4E4oSW+cHAH
	 8vV4VPbwczSoPwX6pFinQr8m9v3ZCHyyUo2f5DzLWXkxOTmS6LKHP0GEUJCGLEsvB+rFo
	 DX3c3ra05ce7BpUENQprOHTEhr3XfVPw1wZH4Oysvxx7aDCeEkvbCA1A6afVwGgrdiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qi8kxAqz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68BE606A68F;
	Thu,  3 Dec 2026 21:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qi8kxAqz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796332262;
	b=L17Jq2R6JQ8fG6jhBS3G9CyWvT44fR/6es4TR9Yb8Szn5CXrRPKt0vkI7Tj4TDpKbML5
	 Xdj4njWHNHGH732JYkaiYgMbZLjI75YW5iDJlPGOG0LUUvmJ2/Hi6YxLYxhWKx/+ht30T
	 cHrIObok+khg9HHScwqGVGylg2cJ9sbXQjThari2YYuYhgBVs8HlEbDg+puaaRMqxPfbn
	 PnxY821I2/gFGw7soP9dx+JeNosQzYlozUgTHQR1qemTIU6Vs99r/LdLTRsyZ42hcxcyr
	 MgIMGoXPCqX2bY2f8hH0qDKbc9PsXEnXwiI63cwmsa0htk6d4QE1qRB50Hr/SkB9Kdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796332262;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HxOebBqhKwaus/QLg1R8iU2+8wCkBRX/CAOQ6zmC9fI=;
	b=aGguTx/2PDyYiVjHer1DVYYGgnU+Uo8G3PUMRlECR02BpvZ9HZ7dfRAUYQw99vTgD+JD
	 kQ/jr6wwUli6hx9bm50pfufOZetXDst3QluKQmBfWpOOgyDUkTWoEbnea1u5HELcQ6VKz
	 L35ck86lh/AefJ/4GBcMUBjPDAiSuZAiMhf4eoFE9xRU+kHPrNaO+Mdj3xBeekgn7TNwt
	 SlLLhHJig7qPW4Za194mxaW/M7drb8lE8RJa4h25WAlJNOpU8WKT9XMv9mC9yAXp30pze
	 bV00WlyTcz5pS4S+gywNihIWC6qZXG7bkFfaWTbM2InLbPR3ybkYOTYDi1EFm4gG1Fg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9DCE41F0092C;
	Thu,  3 Dec 2026 21:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796332262;
	bh=HxOebBqhKwaus/QLg1R8iU2+8wCkBRX/CAOQ6zmC9fI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Qi8kxAqzRjHdYBudePPDPXX/4uEDT2ocFlOx98KxItU6zLtySezagpBW0GhhUtS3/
	 S8ir7TBTDCEA8ydQaUzZnsR4Ioxu4y4kH6AB8dui0al2kTa//BIRavRnDqgnFZj7+y
	 sFv2WN/I743+Gia0WfGHQt1N+2jMh+XtQKyfxYxtraJVKLkDW/GSweI14jQzizycSa
	 EwO0xSUGtG0ozXhoExqVOW4X4ZV3ifB1+xa6k4Sbr9482DoGlp1MJ3mkvk8T2CQw0o
	 YS8KbEv8jP59JKpTo05TXJftMbTJ1IihF3OArJTEOE0yINfl6HVP8i97rdF0Z6UPHr
	 7p+025RiMvLig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ECB6E4FB12;
	Thu,  3 Dec 2026 21:11:00 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 03 Dec 2026 21:10:54 +0000
Subject: [PATCH] libceph: reject secure mode without a session key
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
Message-Id: <20261203-ceph-msgr2-authnone-secure-v1-1-c1cd2150b13b@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMAwA0F8hPdtkTEXirxgOoxRWEwdpmSEh/
 LtTj+/ydjBWYYN7tYPyW0zmVFCfKqAY0sQoQzF455vauzMSLxFfNqnHkNeY5sRoTFkZAw3X9ta
 4MF5aKMGiPMr2yx/d35b7J9P6HeE4PodrpnJ+AAAA
X-Change-ID: 20261203-ceph-msgr2-authnone-secure-acd58760af48
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796332260; l=4175;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=bsyD3KKT3igZ6q7/FdM+5xWdFKz+Gzxt5g9BWznMcJk=;
 b=2g47Kt/S27nHmDkCzG21BuBppgeY3ik5/jj9v5g8E7ghlgImcYRGeWDGdFYPF5jlxQG/y+I/9
 Quywr4tWH+1AejG1bgJe7VLu6jTzuYyAoCLc8PgJ3lhF8fMVltGx1MX
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

process_auth_done() takes con_mode from the peer's AUTH_DONE frame and
passes it to setup_crypto(). With auth_none there is no session key and
no connection secret, and setup_crypto() only warns if the peer chose
secure mode anyway:

	if (!session_key_len) {
		WARN_ON(con->v2.con_mode != CEPH_CON_MODE_CRC);
		WARN_ON(con_secret_len);
		return 0;  /* auth_none */
	}

The connection then carries on in secure mode with no AEAD transform.
The first frame it encrypts, the AUTH_SIGNATURE that process_auth_done()
prepares straight away, dereferences the NULL gcm_req:

	WARNING: net/ceph/messenger_v2.c:720 at setup_crypto+0x264/0x290 [libceph]
	BUG: kernel NULL pointer dereference, address: 0000000000000030
	Oops: 0002 [#1] SMP PTI
	RIP: 0010:gcm_crypt+0x1b/0xd0 [libceph]
	 prepare_head_secure_small+0x8b/0xd0 [libceph]
	 __prepare_control+0xdb/0x1a0 [libceph]
	 process_auth_done+0x2d5/0x3d0 [libceph]

This was reproduced on 7.0 with a monitor that answers a keyless client
(name=admin, no secret) with AUTH_DONE and con_mode = SECURE. The client
crashes whether it asked for ms_mode=secure or ms_mode=crc, because
nothing checks the mode the peer picked against the ones the client
offered. A client with a cephx key is not affected: it offers only cephx
and refuses to be steered to another protocol.

Make the condition the WARN_ONs describe an error, so that the
connection fails instead.

This is a different path from the one closed by the fix for
CVE-2026-22992 (mon_handle_auth_done() now returns the auth handler's
error). With auth_none the handler succeeds, so that fix does not apply,
and the crash above was reproduced on a kernel that already has it.

The problem was found, reproduced and fixed with the help of an AI
coding assistant (Claude). The reproducer, a fake msgr2 monitor in
Python, and the before/after tests ran on the author's lab machines:
stock 7.0.0-43 oopses, and with this patch the connection is refused with
"con_mode 2 without a session key". Built with W=1 on 7.4-rc1 with no
warnings; checkpatch clean.

Fixes: cd1a677cad99 ("libceph, ceph: implement msgr2.1 protocol (crc and secure modes)")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
A monitor can answer a keyless (auth_none) msgr2 client's AUTH_DONE
with con_mode = SECURE, and setup_crypto() only warns and carries on
with no AEAD set up, so the client oopses in gcm_crypt(). Reproduced
on 7.0 with a fake monitor, for both ms_mode=crc and ms_mode=secure
clients. Clients with a cephx key are not affected.

Notes for reviewers:
- This is not the path fixed for CVE-2026-22992; that fix is present
  in the kernel that crashed.
- With the patch, the client re-handshakes about 400 times a second
  while hunting after the rejection. Stock libceph does the same for its
  existing "bad con_mode" -EINVAL (measured 14,137 against 15,030
  handshakes over the same window), so the lack of backoff predates this
  change.
- The client could also reject a con_mode it did not offer. That is
  left out here.
---
 net/ceph/messenger_v2.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/net/ceph/messenger_v2.c b/net/ceph/messenger_v2.c
index b323b61e7023..85132360a2c4 100644
--- a/net/ceph/messenger_v2.c
+++ b/net/ceph/messenger_v2.c
@@ -716,8 +716,16 @@ static int setup_crypto(struct ceph_connection *con,
 	}
 
 	if (!session_key_len) {
-		WARN_ON(con->v2.con_mode != CEPH_CON_MODE_CRC);
-		WARN_ON(con_secret_len);
+		/*
+		 * auth_none yields no session key and no connection secret,
+		 * so there is nothing to set up secure mode with.  The peer
+		 * picks con_mode, so reject anything but crc mode here.
+		 */
+		if (con->v2.con_mode != CEPH_CON_MODE_CRC || con_secret_len) {
+			pr_err("con_mode %d without a session key\n",
+			       con->v2.con_mode);
+			return -EINVAL;
+		}
 		return 0;  /* auth_none */
 	}
 

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261203-ceph-msgr2-authnone-secure-acd58760af48

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


