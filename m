Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282389;
	b=mwwglXLTBp1aXtWzbANv5nWmQoqohWLJVwkKwKZxKEO86x7r9SKEBPyYEkDYrJxFgjSy
	 YTcgo1WMXj6rXADlxoFaaMd5mFK7ervzulCiMpDBcY4dF2Fc5FTYYylKtbW5YvdYWNy4z
	 fMyo9gFRZyNZdg8HAsUBGnr3CDNBIdA6XL/9iU3TdfT0XjnyGZvqOmUfFocyJIKEllzfG
	 MZu2kmSzA9l5xZEuUZVRNsNA6Hdt9terYjGygkwua43kSCXJDWhRXCGT9h4oz73oNaf6r
	 3wNKvAB1h7aQPLb9wnmlTJpkgesJxy+10027gBG9N2fhQTG5h4KssT8EiRilu3XCEFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282389;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q51VPEUALXDZowhLY/206w6mfhcyM8AcSpFJjcOYMd8=;
	b=PmBAe/HkiM6YlOnNM+PhvJdm4Sq3HRxnOZXOc8AX2xJde0inx43nZukT5dyPO4UVVgcs
	 5CxK4rRKtj6qt8HSJAjPQ2xwWPNk+hpbnoRuKHDcJoXbNPL/UAe0D1W0iSvqzBgbKse8H
	 HF3weCZHPoG9FmGLKIOPSbqzz2HAtlvZtD5hJvVVtYMdZOaqPmDf/x1UgGDaMRdFXrOU1
	 +h4Gm9xFfhpKXM80/nCskJwGSK2VP8fwVpfSj0MNGQlfu7xZNs0EZyOcfdx6iOoY4OCcN
	 riXrxkpHnX7n4ACwevogUvUdjb7E++4P4SGlu+G+ZJ/3nHAa9sx6TtRSEZ/IujHHu6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmZhUNfn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD24606A322;
	Thu,  3 Dec 2026 07:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmZhUNfn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796282389;
	b=F7HHPzuld5KgJ5GtaCrvnXlovNElrUBsBft008yTUta/21Bmt6PUd2qyIbIgPXdJAHZz
	 znKoV+b2KLO2SmDDNpHGA8QVnCwErH1mna/rg968demuYzMzHZNVs5s4bv5r91fQfzNO2
	 jJgfufRVrn+4cwm4c1sdSZBMzvORB9PVxPl6/+p90eUKXd0i6kzvzc7Zb+T0nexcpJtvr
	 jmiS0pb+dcOt6w+5PlZzA8u/UuEy1lnLO9lXh8OB3ixwhjcyTHisTv/4ZIvCFuSJ1jMPL
	 +mgSGPEJJ/lAosyDWLLRoAVkxKevAzz9PnTqtb27fMSOtjpunlM/dn4RRUR3GD3KI+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796282389;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q51VPEUALXDZowhLY/206w6mfhcyM8AcSpFJjcOYMd8=;
	b=yTQoCdtiwU705wCLjHlJ4PBDSUafe/wwh7+WEOpGt0SwiX52xkkslAooX5AamB0RLCBU
	 Vq7lXbw/bjGYhqD9kARUsL6V3X75fcacxE/GxDid3HcRn5DcPheCkGhhkoEiLvHLEZIej
	 i7ApF1WaSeheV+sgc0dZL1kQULOiISg12t9lI9KS9vtcVIrEGheJtzgTiL/Nexy8QXhA4
	 ZNWiS9XK847NxE45/wLOs30V2YRRLJJ9PEOOzpM4i5H0Gpcd5tCMUG0gablPzgwN0/RPO
	 /YQ96p0x+UjdriBvr5aAuG4Yxf3n7Q2MuvRyQmT4NkOjRM+ilyOHjltPQoMJZAGJcqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A3631F00896;
	Thu,  3 Dec 2026 07:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796282389;
	bh=Q51VPEUALXDZowhLY/206w6mfhcyM8AcSpFJjcOYMd8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WmZhUNfnTzW0yY2mpyMt75+z5pYKrc/VExxT9y2R8jU1xgr4jFfHQEsnCpB9HFTWN
	 b2kx0ZjmOVQ7knbTWZfChMgpyerTOS+Vy6YIVWN27TkeN1to13aP0chnEwpLfrx4jQ
	 KfltrPvVtLe/luDMnbK7Q/opIlpZ+97YObl9+k2AIxMkfGGf+4HZYFywEbYztA2UGP
	 4/14hD4/q+IXpJI0nIkSrkcD//JhRtVvIWbmYXdbWt4he1ymjpKk4Oqxg4QOe7f4y4
	 JPBhoUXOMp9DL9i3m8CTog9imCkAtB0zSMa6aK3V2q41C2ivpUUFP12/gKzAMpBrEo
	 6tcHGjNpmiN3g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 069FE4F835;
	Thu,  3 Dec 2026 07:19:48 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 03 Dec 2026 08:19:42 +0100
Subject: [PATCH v2] ceph: only check the caps of a clean file early after
 its last close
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
Message-Id: <20261203-ceph-cap-idle-release-clean-only-v2-1-19cb641fb484@clyso.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOQQ6CMBBFr2K6dkynECSuvIdhMS2D1NSWtEgkh
 Ltb4ACuJu/n579ZROJoOYnbaRGRJ5ts8BnU+SRMT/7JYNvMQklVoUQJhoceDA05dwyRHVNiMPl
 4CN7NUEgirEkiFSTyzBC5s99d8WgOTh/9YjNuu1ujt2kMcd5/mHDrHTol8b9uQkDoSq2rmq5l2
 eq7cXMKFxPeolnX9QfC+Avu4gAAAA==
X-Change-ID: 20261010-ceph-cap-idle-release-clean-only-30aa18a01a3a
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796282384; l=5280;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=IlrE7bmQHMWVm8srvly1hUvRTRc1FnhkRjVk6nPzdB8=;
 b=x5xEg6HCRoTW+t6PXnloiME7cvuMejhdTElJ7hnN2/Ulu5SomPzzN60AwWPABTkatvvHaqNoS
 9QLsn1WX57cAdJXUbKDekjT9sfA03HBgyB/TeolTiMVIN6M96p7hqzJ
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

Commit 2377544a8ffe ("ceph: check the caps of a closed file after
caps_wanted_delay_min") queues every regular file that still holds
exclusive or write caps for a cap check caps_wanted_delay_min after its
last close.

Leave out a file whose dirty data is not yet written back when that
check comes due.  Its caps get checked anyway when its writeback
completes (ceph_put_wrbuffer_cap_refs()), which flushes and gives them
back in one message, 30-35s after the write with the default
dirty_expire_centisecs.  An earlier check has to flush them first, a
second cap message and a second inode update in the MDS journal for
every such file.

That extra cost hits any workload that writes files and closes them
soon after.  Measured with mdtest on bare metal: 1 MDS, 2 BlueStore OSDs
on NVMe, 4 kernel mounts, 16 processes.  "small files" creates files in
one shared directory and writes 3901 bytes to each, "empty files"
creates empty files, a directory per process.  Medians of 2 runs.  Caps
messages are the ones the MDS handles, journal events the ones it logs,
both per file:

  +-------------+-----------------+--------+-------+
  | workload    |                 | before | after |
  +-------------+-----------------+--------+-------+
  | small files | kops/s          |   6.64 |  7.87 |
  |             | caps msgs/file  |   1.98 |  1.09 |
  |             | journal ev/file |   2.98 |  2.09 |
  | empty files | kops/s          |  10.15 | 10.31 |
  |             | caps msgs/file  |   1.00 |  0.99 |
  |             | journal ev/file |   1.99 |  1.98 |
  +-------------+-----------------+--------+-------+

The early check made writing small files 13% slower (from 7.66 kops/s);
with this it is back to where it was.  Empty files still give their
caps back early.

Checking such files after a fixed delay instead does not help.  With
10s or 20s writing small files is as slow as before (6.65, 6.66), with
30s it is half way (7.36), and from 40s on it is the same as with this
change (7.81, 7.88): by then writeback has given the caps back.

Still queue such a file at its last close, and skip it only when the
check comes due.  Its writeback may complete before
caps_wanted_delay_min is up, e.g. with an fsync() or sync() around the
close.  The check at writeback completion then still finds the caps
wanted and leaves them to caps_wanted_delay_max: left out at close, the
file would give them back about 65s after the close instead of 5-10s.

Fixes: 2377544a8ffe ("ceph: check the caps of a closed file after caps_wanted_delay_min")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
A follow-up to "ceph: check the caps of a closed file after
caps_wanted_delay_min", which is already in the testing branch: v1
also checks the caps of files with dirty data early, which costs the
MDS a second cap message and journal event per file and made writing
many small files 13% slower in mdtest.  This brings it back, see the
numbers in the commit message.

Alex pointed out in his review of v1 that a MAP_SHARED store on a
client holding Fw but neither Fb nor Fc (the file in MIX) dirties the
whole folio, so its writeback can overwrite a write another client has
completed.  That happens without this patch as well, and is left for a
separate discussion.

Link to v1 of that patch: https://patch.msgid.link/20261008-ceph-cap-idle-release-v1-1-86e7a8bf36d0@clyso.com
---
Changes in v2:
- Queue a file with dirty data at its last close again, and skip it in
  check_delayed_caps_list() only if it is still under writeback by
  then.  v1 left it out at close, so when its writeback completed
  within caps_wanted_delay_min of the close (e.g. fsync() or sync()
  around the close), the check at writeback completion still found the
  caps wanted, and they were given back only after
  caps_wanted_delay_max: about 65s instead of 5-10s (Alex Markuze).
- Link to v1: https://patch.msgid.link/20261201-ceph-cap-idle-release-clean-only-v1-1-f4bb68a744db@clyso.com
---
 fs/ceph/caps.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index cc8748f7e0bd..9ea880f20559 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -5047,6 +5047,22 @@ static unsigned long check_delayed_caps_list(struct ceph_mds_client *mdsc,
 			break;
 		list_del_init(&ci->i_cap_delay_list);
 
+		/*
+		 * A closed file with dirty data not yet written back gets its
+		 * caps checked when the writeback completes
+		 * (ceph_put_wrbuffer_cap_refs()), and that check flushes and
+		 * gives them back in one message.  Checking them now could
+		 * only flush the dirty caps, not give back BUFFER while it is
+		 * in use: a second cap message and a second inode update in
+		 * the MDS journal.
+		 */
+		if (list == &mdsc->cap_idle_delay_list &&
+		    READ_ONCE(ci->i_wrbuffer_ref)) {
+			doutc(cl, "skip %p %llx.%llx with dirty data\n",
+			      &ci->netfs.inode, ceph_vinop(&ci->netfs.inode));
+			continue;
+		}
+
 		inode = igrab(&ci->netfs.inode);
 		if (inode) {
 			/*

---
base-commit: 3f90412e989cb381d4bf96260468f5c7b2d08655
change-id: 20261010-ceph-cap-idle-release-clean-only-30aa18a01a3a

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


