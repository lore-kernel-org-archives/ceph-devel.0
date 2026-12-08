Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728501;
	b=nGLctKc1anqbKlDIofU3wO0byXZjE2eS6eyn3WUc9aPPnSgd7OPzHfrXCfYJ77+OB1xW
	 H/TtkferhG4S+3iwjSveJph+Mcq0k0cNjjYZoSYVLbog9GB3GgKAMpf/uQRVeyF8t4xY7
	 zv0u5UYsGcM+hgQ8FY4ixk4phpSA0XRXHDpBqscaJe6v4cGwI4jS7dIfLhgPjkTPMlmmY
	 XtV5opWmkTsY9tnbUnxSBO4XBlUbD9V+9XkOYskSvxzGEtaRzkkp3bEb29GmERR6BSsSs
	 6j30Uw5/HIZz5bRn1iar2CwZeViVj3uKvze+FAOauvrQVxfTJEVyi3yD0qEW+by/wgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M3ZP+W1k2q3ZGgUrMRULhDPGJhUXm5PpypkXRx0EyjY=;
	b=4yTaj0O9Xa+LASzFsaO6qx1/vWjNKjvGLZDzPZGreF99JmfvZal921iYNli64xRs2fbx
	 zbydlYKB0Jts4k4LgNg7WS+PwZ0ZyNsFKSXIOOSnH5+vHAqDwUPEwTK9CJRsVoyGICG7O
	 i/elypJB4LATlFKM48T7D47D10/LcRMVYyy/YYojHzYjc/2ujQdhx07X+QUeS5on7iqcT
	 LZVNuKUlTULxB8gp8U2AgBZ/N3+Z5adjUXzZVoKsvMmKE3ixXVTa12Rp0s6HFFUpJFI0k
	 mLR/E9NgFJSO+0lWT+fJwTNv/bmmEywZnioffFEY0qdtXa+TN4b+eLtrHFLVlJcPNYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Whlak7RA;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDAB606A685
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 11:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BDAB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Whlak7RA
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so2935868a91.3
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 03:15:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728501; x=1797333301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3ZP+W1k2q3ZGgUrMRULhDPGJhUXm5PpypkXRx0EyjY=;
        b=Whlak7RAbMrn9MP8vhfp+zUqpJMDUhYRuz8BHik7QstjjaGdw+mSecCV0ElMsQKzyd
         FVcX2+M3In0fmRiQJtgQedoVZvoaSjaQR6gftdm+YYk5tmQkiF9HXTNi227s8pCWDik8
         6ntJD4WMxUMBLo8jfIwjydZ2+PovdYJFIk3Gls4AkV8Xp75ElasIS+yKWL+orcVdsjzq
         36It9Pm0W1lbOT3y+tnEhnRGysAo3MbcQpYN0Vw8HBQyc2jLGLfGzeCFXmBZmeySW3kB
         AuAGi+2Y3o8FcHz9nit3bB2rEVpjDl6vi3di5ikIBkYM4T8pnMgoMZMqLJ8hjNEmdvmo
         21pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728501; x=1797333301;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3ZP+W1k2q3ZGgUrMRULhDPGJhUXm5PpypkXRx0EyjY=;
        b=n1owY39p0PouUXNPJ74vQ5d/WZBB6QjO8MIxEgddZK4KJGsMJxTvKEzbR16wqS8YGR
         uCCuPsE4TQ4XFWtrYXAsKdYX1KtElAEiX1NFH6aLCeajVart1hj+MJGC0xfPfDito/wo
         unLydjzL85PW80yv/1yF0ojQiaCzaThPagNFoIl8LJbt5pX04riSzoHPM+Sauofvbtgf
         CZe+UbqH9oj0AjNH5m+NWIlBXDuVNIjseA6Clz3iceJm4J613DdZDqwzfUEetVZeS3sQ
         /kLETFbMf2Orgs6JD2sVyTRj+PnEGVH3tt/QIoqPfgIhMsb8BTj7OdqSS66YzrJAu8lc
         XmEA==
X-Forwarded-Encrypted: i=1; AL+hErGSu++Xy0SonRjLWMSsOx3SQzyCEQckxLlx75gXTVbpi4bz0E/rIfLarx4t2qIMlQirM4beUixr23Iv@vger.kernel.org
X-Gm-Message-State: AB4q+uGU2YEVVcw+VkAJTiX9loppJ+EhtP6DyxU0neGIwc44jf1Phcg/
	D2NN+qRrgn6IRHUnFAgC2steMoVJbHpJdviYysRthB6GNU6Fcnuxn8pr
X-Gm-Gg: AZFdTZdaaOtaxGXsvbguab7rigTgdk2lgdrPaSntDxtMAoi3b428Vrz0YLZQKefZxmS
	eInYwv9Gfr6ge2M3RgpNFoBhEPYN2sbU//lgkKDBThEuBO20ZdlloiOlQ/OVN/tdk019Bclo2am
	9mD0L2aOT4N+ElRCEywNxjQySQbcngkAx4MrDCqJdM4Qx7iXOdMgsyMx56msLmyq1i4H/vmUfcW
	fIhzrI5krhIneL+akbjWDN1P2mT0TLZL4AMo2uEifkqVVmjvjBWgdY6c1ZF4AjW0hYzPMH1V3DA
	d01SYaoJxc9XWKpZ1MIgKRt+qXX4Gir8lQIpOkDKiLPJ0zVCFgblN5gUW22KDBhJjzvOAuKMKHa
	qQQK3qQVNIoK5b9q1HYxfg8OeS9898x9Y+Cf0O77t7TCnzB4icqsYVpLNIPNMaGWL7eIDX/lVcK
	aqihxK1xdNKsyl9bD64rKlI6EVAqDqSXd8GJ0Wf+U/zYAa0Xh91I8xhG6ZUrm+3EyCxyE5xfHtu
	tYllbbGRyoDMulelWMQM3cClZR1jeAjnHbnOdfguDWxTz0PVqF3SwIIGjMW1q3ktLBZrr7PZtj3
	5dJBZY69CGdg/gwGOk3sbg908nHXvN2lzqQIJRMBvTxXqRIo5ZHZKoa66jyMeu3n2dgXQzyA/zK
	1
X-Received: by 2002:a17:90b:3986:b0:3b4:a90:7f3b with SMTP id 98e67ed59e1d1-3b5e06a884cmr13013763a91.56.1796728500436;
        Tue, 08 Dec 2026 03:15:00 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef66sm7605101b3a.10.2026.12.08.03.14.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:15:00 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	Yiming Zhu <zhuyiming@kuaishou.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH v2] libceph: validate auth protocol before teardown and guard ac->ops
Date: Tue,  8 Dec 2026 19:14:55 +0800
Message-ID: <20261208111455.1702648-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

After a monitor session reset, ceph_auth_reset() sets ac->negotiating
again.  If the CEPH_MSG_AUTH_REPLY to the new hello carries a protocol
other than the current ac->protocol, ceph_handle_auth_reply() destroys
the active handler (such as cephx, discarding its existing tickets) and
sets ac->ops = NULL before calling init_protocol().  When
init_protocol() then fails on an unsupported protocol number, ac->ops
remains NULL while existing OSD and MDS sessions are still live, and
even after reconnecting to a real monitor the client can no longer
reclaim its global_id because its cephx tickets were destroyed.

In addition, ac->ops can legitimately be NULL before initial protocol
setup completes or if init_protocol() fails (for example, -ENOMEM or a
missing secret after tearing down the previous handler on a protocol
change).  Unlike ceph_auth_is_authenticated(),
ceph_auth_add_authorizer_challenge(),
ceph_auth_verify_authorizer_reply(), and
ceph_auth_invalidate_authorizer(), three paths that can run while
ac->ops is NULL dereference it without checking:
 - __ceph_auth_get_authorizer(), when an OSD or MDS connection prepares
   an authorizer during reconnect;
 - ceph_build_auth(), called from the monitor client's delayed_work via
   __validate_auth() and via ceph_monc_validate_auth() (which lost its
   !ac->protocol check in
   commit 464691bd52b4 ("libceph: ceph_build_auth() doesn't need
   ceph_auth_build_hello()"));
 - ceph_auth_handle_bad_authorizer(), on msgr2 service AUTH_BAD_METHOD
   replies.

Observed during protocol fuzzing on an instrumented v6.19 kernel (KASAN;
Tainted: G B from an earlier KASAN event in the fuzzing run):

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000005: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
  RIP: 0010:__ceph_auth_get_authorizer+0x1db/0x3f0
  Call Trace:
   mds_get_authorizer+0xf3/0x160
   prepare_write_connect+0x422/0x880
   ceph_con_v1_try_read+0x4ab2/0x6020
   ceph_con_workfn+0xa26/0x1340

Xiubo Li reproduced both this crash and the follow-on ceph_build_auth()
null-ptr-deref against a fake legacy monitor returning an unsupported
auth protocol after session reset.

Reject unsupported protocols in ceph_handle_auth_reply() via
is_supported_protocol() before tearing down the current ac->ops handler,
preserving active cephx state and tickets across AUTH_REPLY messages
that carry an unsupported protocol.  Also check ac->ops against NULL in
ceph_build_auth(), __ceph_auth_get_authorizer(), and
ceph_auth_handle_bad_authorizer().

Compile-tested only on top of d14d00a5fea1; not runtime-tested by me.
Xiubo Li verified an equivalent change with the reproducer in Link:
below.

An AI assistant was used to help draft this patch and changelog.

Link: https://lore.kernel.org/ceph-devel/CAOJNxR+b8zus1nmoUvB_h6mUwyGcQSa_8ZWmgYf5LGTd3FhDeQ@mail.gmail.com/
Suggested-by: Xiubo Li <xiubo.li@clyso.com>
Fixes: 464691bd52b4 ("libceph: ceph_build_auth() doesn't need ceph_auth_build_hello()")
Fixes: cd1a677cad99 ("libceph, ceph: implement msgr2.1 protocol (crc and secure modes)")
Fixes: ce287162d973 ("libceph, ceph: make use of __ceph_auth_get_authorizer() in msgr1")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
v2 (per Xiubo Li's review and reproduction):
  - Reject unsupported auth protocols via is_supported_protocol() in
    ceph_handle_auth_reply() before destroying an active ac->ops
    handler, preserving existing cephx tickets across AUTH_REPLY
    messages carrying an unsupported protocol so monitor and MDS/OSD
    sessions can recover cleanly.
  - Also check ac->ops against NULL in ceph_build_auth() and
    ceph_auth_handle_bad_authorizer(), and add Fixes: 464691bd52b4
    along with Xiubo Li's Suggested-by tag and Link to the review.
  - Describe the exact ceph_auth_reset() -> ceph_handle_auth_reply() ->
    init_protocol() mechanism in the changelog.
  - Note: the ceph_build_auth() NULL check overlaps with patch 1/2 of
    Yiming Zhu's series (and can be dropped if 1/2 lands first), while
    this patch complements patch 2/2 (finish_hunting() in mon_client.c):
    https://lore.kernel.org/ceph-devel/20261204082344.3384434-1-zhuyiming@kuaishou.com/
  - v1: https://lore.kernel.org/ceph-devel/20261206205626.1574955-1-zong.carry@gmail.com/

 net/ceph/auth.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/net/ceph/auth.c b/net/ceph/auth.c
index 17660bde896b..0346177a0c94 100644
--- a/net/ceph/auth.c
+++ b/net/ceph/auth.c
@@ -21,6 +21,17 @@ static u32 supported_protocols[] = {
 	CEPH_AUTH_CEPHX
 };
 
+static bool is_supported_protocol(int proto)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(supported_protocols); i++) {
+		if (supported_protocols[i] == proto)
+			return true;
+	}
+	return false;
+}
+
 static int init_protocol(struct ceph_auth_client *ac, int proto)
 {
 	dout("%s proto %d\n", __func__, proto);
@@ -239,6 +250,12 @@ int ceph_handle_auth_reply(struct ceph_auth_client *ac,
 			ret = result;
 			goto out;
 		}
+		/* don't tear down the current handler for a bogus protocol */
+		if (!is_supported_protocol(protocol)) {
+			pr_err("bad auth protocol %d\n", protocol);
+			ret = -EINVAL;
+			goto out;
+		}
 		/* set up (new) protocol handler? */
 		if (ac->protocol && ac->protocol != protocol) {
 			ac->ops->destroy(ac);
@@ -289,7 +306,7 @@ int ceph_build_auth(struct ceph_auth_client *ac,
 	int ret = 0;
 
 	mutex_lock(&ac->mutex);
-	if (ac->ops->should_authenticate(ac))
+	if (ac->ops && ac->ops->should_authenticate(ac))
 		ret = build_request(ac, true, msg_buf, msg_len);
 	mutex_unlock(&ac->mutex);
 	return ret;
@@ -315,6 +332,10 @@ int __ceph_auth_get_authorizer(struct ceph_auth_client *ac,
 	int ret;
 
 	mutex_lock(&ac->mutex);
+	if (!ac->ops) {
+		ret = -EINVAL;
+		goto out;
+	}
 	if (force_new && auth->authorizer) {
 		ceph_auth_destroy_authorizer(auth->authorizer);
 		auth->authorizer = NULL;
@@ -648,7 +669,7 @@ bool ceph_auth_handle_bad_authorizer(struct ceph_auth_client *ac,
 	       ceph_auth_proto_name(ac->protocol),
 	       ceph_entity_type_name(peer_type), result);
 
-	if (ac->ops->invalidate_authorizer)
+	if (ac->ops && ac->ops->invalidate_authorizer)
 		ac->ops->invalidate_authorizer(ac, peer_type);
 
 	mutex_unlock(&ac->mutex);

base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.49.0

