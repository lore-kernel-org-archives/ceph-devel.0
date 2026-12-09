Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816711;
	b=C0j8NmZ9c6S84f3gysJpi3Nu+49wROj7U90QyR1oCRB3+fvzmJ8jEmm2ldwSyMoEtw6a
	 94NVO3eJxcJk5JTTM2DM82QI5LrzgVIGMPqH6k7BBVxVWTwrJ4ljKOyXFY8MbocjjbHo6
	 Dy8GXx4frK8GK1oUaJjtk+hojMIuunp1gIrb1OYd+PNC2YBySW540Dr6y2yJFDQzgZzfv
	 wMxv39UzCbEKn1ku5iggD0e0Jv1AbmWaS0/eAaeJ2gVZGgHFWvOiWWGvgRysHLdlV6qTw
	 TihAbVKzfZXd2ErBQzDm92J1ecv5eDr4iercvGqoIUMo+F46ZvY3jlUvlLT+HQg1xGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816711;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3qLHTyeXoOviu7DQ5QJVef5eTgk8J/LQ249Vb+CKFkw=;
	b=1FOLirzjJAv4PhYpO9qg6uCW9cgB7nmXvO8O5lPyhtnVaJZ1ZVVjhusTlmfMtazPyW90
	 ZY7ek+htDqqAKZpdFkKYRMeLK/HHO0lhZwy5S1T3l0zPRsWB74zafHo/SPJlPRdjrm1vJ
	 P+yEDuA53bKl3bKJp5vyPNQsi5VXRcClVSwtdrYIpjvyEXYy5LdPZqk+t0TzbhVzM1nUe
	 hvGh64djTUK2O5amhvSgUwQvZfjJHVMbkflUXqiwDsKPjAB/mj4XAZqvJtQMuoCEhI/jd
	 xiQdu0OAkpkDLzLdELf2EH0tMrQMyQdqDZYYHT6pjf2PrUo4cL/v3qrZ4D9IgyyOcpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTPC2S49;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 400C2606A6AC;
	Wed,  9 Dec 2026 11:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTPC2S49
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816710;
	b=ycyJxammEQ85SsRK4ZAFVUcc2nxbhr4c/SgFtFWxGHuEVYtoun9aIJ1yQ+H5BZ2iLDPR
	 lHthpJ2y3M9G6QCVFsoBeFmpVu2Hc/vByI0eQjtGNHswG+yn0+Eg5KOr1/HMWk1gOM/sW
	 TDo1XXv1BaE8VxEMWa/6SsWrUtHVwTGtDrWeZZoFmumNlWnxbE/9P6nJ12qTetJArpwgI
	 YuBqjjwPq6Et+Q94yT2CgRaaZSI/Hv/LJd2AOsKL9s8OT9JJBonUp1LdDoEdk8Q9at2Vg
	 7qKbE0455TxlJyrgYKL9h0WJaWD6I0+3/m5KXEqhh/qf6QV0S6Fnm7PGk+1vFIm6S8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816710;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3qLHTyeXoOviu7DQ5QJVef5eTgk8J/LQ249Vb+CKFkw=;
	b=WdzNyMDNMB+T8/mAH/FAHykIBFlv2udogd54FlJdMWk7jLbIqYELuK7yyry0ZMty4hC2
	 bGqlb6Se+HG6X7YTS6cW6Yw5Hr7KGGJHGEoWeQpUI7PinOKHp+aFRK/i2otR3HQJvr0og
	 Wnw18idjZS8fs0n9kcN52+qrC2B5QdlH9/TT+0CTIsjo7XcBwH5MCt4T4lGev/jzcIHcL
	 iM0tRoFqqZ2Z09w9Ze+m1Mnz59WiTaVjGoO92dSz7uCYYKMdbjUWXyzZxnXAL3ES+JjHW
	 fCqwr/PbtOjcXBJFGJiugklM68Bp/UpNo3mldETgzR4BG9jA5/rJnZayV6tlLvEYwOQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 069FD1F00A07;
	Wed,  9 Dec 2026 11:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816710;
	bh=3qLHTyeXoOviu7DQ5QJVef5eTgk8J/LQ249Vb+CKFkw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CTPC2S49XJ29oJSIHAHGe25MFzacjAnqfhhDCuLw9bA8f144J5Ku7E1YF4774tsyk
	 FUW47tiEqnXnXxjZkAxixVriTNIRcp9ZbZy5mF6JeUzYGoV8IR4kh13QExZraNolMj
	 IQm+dVqU9Ev6mEpXsC4XMDGt+eoUn8nfaCsvJkwK/zCgQ1JBQm7yr+NKv606Z4Thqe
	 fVcT3BmFgKDLRFoTCO3+zXSRmTeXYYyw1KVoJetbe7dwigPVuXwcFyszMXK4UwC4Lp
	 nncKcyY0HiOuzLS5DBqn7If1w6vdnkMZWdDLFw9cSgWGds5m79LlRAupDMnbzw2kVr
	 0oyWwJuyH3oIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 86829518C1;
	Wed,  9 Dec 2026 11:45:08 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 09:32:43 +0000
Subject: [PATCH v2 4/8] libceph: skip only the rest of a revoked message on
 msgr1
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
Message-Id: <20261209-b4-libceph-revoke-fixes-v2-4-6708829b13db@uk.ibm.com>
References: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
In-Reply-To: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Milind Changire <mchangir@redhat.com>, 
 Chris J Arges <carges@cloudflare.com>, 
 Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Yiming Zhu <zhuyiming@kuaishou.com>, 
 stable@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816706; l=5296;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=YC0kODylD0+4gT+brvW2WZqjpsRxaPkFIkZnJzeAC7E=;
 b=5KzP7EAVBsV4NnCy0yDgwH/2hZbqfF/fSf9u68m6pK8YmEa3hJeTyiAsj+MvNljHI9Lta4NID
 s0Sz9rAWN3PBAgePlTCd1rY6JeySLujTzoCTHfyCCohS10JnmGKxYTn
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

ceph_con_v1_revoke_incoming() skips what it takes to be left of the
message: in_base_pos less the lengths of the header, front, middle,
data and footer.  But in_base_pos counts the header and the footer only;
the front and the middle are counted in their kvecs, the data in its
cursor.  A message revoked after any of its front has come is skipped
by all of its front, middle and data again: the connection reads its
next tag from the middle of a later frame and faults, or, if the OSD
has no more to send, waits for bytes to skip, keepalive acks included,
until the session is reset.  A revoke during the footer skips the whole
message once more.

Count the bytes of a message's data that have been read, as a sparse
read's pieces have no cursor that would tell, and skip what is left of
the front, middle, data and footer.  Use sizeof_footer(): a peer without
MSG_AUTH sends the old footer.

Found and fixed with the help of Claude Code, an AI coding assistant.

Fixes: 0d59ab81c3d3 ("ceph: keep reserved replies on the request structure")
Cc: stable@vger.kernel.org
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
---
 include/linux/ceph/messenger.h |  1 +
 net/ceph/messenger_v1.c        | 36 +++++++++++++++++++++++++++---------
 2 files changed, 28 insertions(+), 9 deletions(-)

diff --git a/include/linux/ceph/messenger.h b/include/linux/ceph/messenger.h
index 89302b71ece4..47abfe624be6 100644
--- a/include/linux/ceph/messenger.h
+++ b/include/linux/ceph/messenger.h
@@ -342,6 +342,7 @@ struct ceph_connection_v1_info {
 	struct ceph_msg_connect_reply in_reply;
 
 	int in_base_pos;     /* bytes read */
+	int in_data_recvd;   /* bytes of the message's data read */
 
 	/* sparse reads */
 	struct kvec in_sr_kvec; /* current location to receive into */
diff --git a/net/ceph/messenger_v1.c b/net/ceph/messenger_v1.c
index 056fa3cd63f1..97834245321f 100644
--- a/net/ceph/messenger_v1.c
+++ b/net/ceph/messenger_v1.c
@@ -628,6 +628,7 @@ static int prepare_read_message(struct ceph_connection *con)
 	lockdep_assert_held(&con->mutex);
 	BUG_ON(con->in_msg != NULL);
 	con->v1.in_base_pos = 0;
+	con->v1.in_data_recvd = 0;
 	/* a revoked message or a fault may have left a sparse read's chunk */
 	memset(&con->v1.in_sr_kvec, 0, sizeof(con->v1.in_sr_kvec));
 	con->v1.in_sr_len = 0;
@@ -1076,6 +1077,7 @@ static int read_partial_sparse_msg_extent(struct ceph_connection *con, u32 *crc)
 		ret = ceph_tcp_recvpage(con->sock, rpage, (int)off, len);
 		if (ret <= 0)
 			return ret;
+		con->v1.in_data_recvd += ret;
 		*crc = ceph_crc32c_page(*crc, rpage, off, ret);
 		ceph_msg_data_advance(cursor, (size_t)ret);
 		cursor->sr_resid -= ret;
@@ -1098,13 +1100,18 @@ static int read_partial_sparse_msg_data(struct ceph_connection *con)
 		crc = con->in_data_crc;
 
 	while (cursor->total_resid) {
-		if (con->v1.in_sr_kvec.iov_base)
+		if (con->v1.in_sr_kvec.iov_base) {
+			size_t got = con->v1.in_sr_kvec.iov_len;
+
 			ret = read_partial_message_chunk(con,
 							 &con->v1.in_sr_kvec,
 							 con->v1.in_sr_len,
 							 &crc);
-		else if (cursor->sr_resid > 0)
+			con->v1.in_data_recvd += con->v1.in_sr_kvec.iov_len -
+						 got;
+		} else if (cursor->sr_resid > 0) {
 			ret = read_partial_sparse_msg_extent(con, &crc);
+		}
 		if (ret <= 0)
 			break;
 
@@ -1153,6 +1160,7 @@ static int read_partial_msg_data(struct ceph_connection *con)
 			return ret;
 		}
 
+		con->v1.in_data_recvd += ret;
 		if (do_datacrc)
 			crc = ceph_crc32c_page(crc, page, page_offset, ret);
 		ceph_msg_data_advance(cursor, (size_t)ret);
@@ -1195,6 +1203,7 @@ static int read_partial_msg_data_bounce(struct ceph_connection *con)
 			return ret;
 		}
 
+		con->v1.in_data_recvd += ret;
 		crc = crc32c(crc, page_address(con->bounce_page), ret);
 		memcpy_to_page(page, off, page_address(con->bounce_page), ret);
 
@@ -1674,19 +1683,28 @@ void ceph_con_v1_revoke(struct ceph_connection *con, struct ceph_msg *msg)
 
 void ceph_con_v1_revoke_incoming(struct ceph_connection *con)
 {
+	struct ceph_msg *m = con->in_msg;
 	unsigned int front_len = le32_to_cpu(con->v1.in_hdr.front_len);
 	unsigned int middle_len = le32_to_cpu(con->v1.in_hdr.middle_len);
 	unsigned int data_len = le32_to_cpu(con->v1.in_hdr.data_len);
+	int hdr_len = sizeof(struct ceph_msg_header);
+	int left;
 
 	lockdep_assert_held(&con->mutex);
 
-	/* skip rest of message */
-	con->v1.in_base_pos = con->v1.in_base_pos -
-			sizeof(struct ceph_msg_header) -
-			front_len -
-			middle_len -
-			data_len -
-			sizeof(struct ceph_msg_footer);
+	/*
+	 * Skip the rest of the message.  in_base_pos counts the header and
+	 * the footer only: the front, the middle and the data are counted
+	 * where they are read.
+	 */
+	if (con->v1.in_base_pos > hdr_len) {
+		left = sizeof_footer(con) - (con->v1.in_base_pos - hdr_len);
+	} else {
+		left = front_len - m->front.iov_len +
+		       middle_len - (m->middle ? m->middle->vec.iov_len : 0) +
+		       data_len - con->v1.in_data_recvd + sizeof_footer(con);
+	}
+	con->v1.in_base_pos = -left;
 
 	con->v1.in_tag = CEPH_MSGR_TAG_READY;
 	con->in_seq++;

-- 
Git-155)


