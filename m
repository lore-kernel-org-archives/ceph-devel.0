Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797841122;
	b=X7Jg+CbXluaBDbp+lMUft6C3rL4ht08oYVXFJFlSxA3deHTCp4QYjcrNrXPXxobtmBb7
	 3QFZC1R9WlP5brO8KtTTILgi1SQ9WNujKHG8IRebRzVT5DQ6TRva9QbeYBKZKEbzv8oFJ
	 Ju46vg0yZxzANwBi+VSUOfthIrh1PMkHScFc+gbGme2cx5ziUL+sI5PpVeHqzWQT47oPv
	 QIIHqU/ge+hjWafcygTLXi+LhitKeOaGyKWIDDXXSf6bJMo2MInQbqR+X9VDWqxGC4cqh
	 PW0TGMgIG4SuBLCbXL64jQfodHbzh8memki43+84wJcq98NnCx845+1Xt/Ew9Nnarhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841122;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AUVYngSUpRYqwV2vaHqdHZZsPNuZqhYseDOsMOLmuqM=;
	b=3aCeBi7zAyuLfUxUzdQsjOsxrzWpq44XN7KF1EcBRiV3jAgFpzf5FY0bMkEgX+DprkFZ
	 /Xz71IS1z3vu2k/APKzUQLg9d7LczZs8l8Tej/Km9luGXW6bHPXGvk88mbva2Neb+wQTs
	 2H5JXW41Pdq6/gtRb3N2DQPk2KMYe8gpHRe8opOtjMoVkgk28N0g6pbbmEzjJoEyRuLFS
	 jXvqfYBUXXLSci+vBpiJYTYpI6gpEpMtY03wr0AkeIdJpDMc0PI4zzgIBCtXUjbw0mvFW
	 +FCIaOkREq8GH9JSPNlK4bVeAPEhufhXdXk92iqHGVZt4SfoHMdis0cwpAijl0OBt+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TberAZZK;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50778606A33B;
	Mon, 21 Dec 2026 08:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TberAZZK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797841121;
	b=TqMKztQ/EyWrWFgb4WfSicx5TC+qr/d1HCB9Fs8XpIVYwd9MY2v9PvachJPSZiyBUiIM
	 kqR31RgkzRCjoQ/bBODJPkf7Fu1Jlzz/oIZ72P1IqNrnyPSK7BS7Ekpi4PcaPr7j3vFc/
	 3PfwZFJ11TrRY0VG/5vo89pp5rhvTbKtWnppwg/dfAx1rDPKFpldg93xt7lDDfwcG75uy
	 SrEJnquiVoGjS8uLyNhdP9CDVPZh01obnx40KFOokQ7Z964Qaq5wI9YxJmzk1dcjh3E8g
	 LMva65AUwTKmhgwM34o71ZrcVKejDupJu3KdP82vMz0VLKuyg3ywVP0gOhhLLSQahaw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841121;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AUVYngSUpRYqwV2vaHqdHZZsPNuZqhYseDOsMOLmuqM=;
	b=JVLsB8P+0y0D9RCPwysiel4vGsR0vSA22+zaH41YqiI0X0N2vM5lPswFVPdVqdZhKyIB
	 o30QzdOXHabJxGQy2Wh0+OJcN/kefy7lwEvVhh0HqpB8fKYh54Z8p4GxBphQyOZUnYSzw
	 ol5A2qaMqIaIk1QbAmNTLQEg8eswZ9NxbIMn52UX3vL1c1EgQT8oZp3yoqJezkLMILPD+
	 tekHqRYIWF3mHu+oDQ5oT7Ln4afljOUfc/3mwN0iVfpfLX40ldFKFpzQ16JjrRRM/S572
	 0FPaCkGG+2B3P0CwjkROeXKR//uF5xADbkMQE6uIbyUuUAl1xF+cB4QPzhRw/xFSPoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E56B1F000DD;
	Mon, 21 Dec 2026 08:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841121;
	bh=AUVYngSUpRYqwV2vaHqdHZZsPNuZqhYseDOsMOLmuqM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TberAZZKpPvN0sYAR+5IhC/p4hzbt7AbUa+BbSsB/9QeAqQFMKPxgtmNbSJqINWGf
	 oUmbd8SRAbcAy05ZDTwEdcr0x+JyaYz/6FCNBaIbejVF7FbqGKqPM2MDbdGrKfk5Cw
	 9qKKKzqpRg4hzCrMET8iYIqc4GDX3ruJJWw4dGIOQQIr/s6RaonTs/jEnAmjHwFu1j
	 +pZ4cYpzAx2tLy0MdxKZeCHZ6OdLpLZ3uLlyQbbHGYBngnCTHgeKB8ZTEak7ycgIdC
	 9oq0a3lY/v59C3cRXDvvZFd6sUVWncAGt+8qtO83ebmtVzBbBnaxDA6IqS95p17jI8
	 yCQfbmhrDPCuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E132560A7;
	Mon, 21 Dec 2026 08:18:40 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 21 Dec 2026 09:16:22 +0100
Subject: [PATCH v4 4/5] ceph: check the caps of a closed file the MDS
 thinks we read sooner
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
Message-Id: <20261221-ceph-drop-stale-wanted-v4-4-da53084d958a@clyso.com>
References: <20261221-ceph-drop-stale-wanted-v4-0-da53084d958a@clyso.com>
In-Reply-To: <20261221-ceph-drop-stale-wanted-v4-0-da53084d958a@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?PATRICK_B=C3=89GOU?= <patrick.begou@univ-grenoble-alpes.fr>, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797841116; l=4284;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=WBS2vBNbvgMkku0UdPP4eCUJ+KXQtuIaFROV+o5vAmw=;
 b=NJytqgMYwlFZUamgX9N2j/2keiJbTgGA6iLNNtyG0W6R4cxoY3DUq/uLWtJyMi1W3iO/2xnn8
 xSJUbbrmW81AvAsyohvRCAZcxOu3xaLrcmMamLZx30fngIq9WlOlZ6a
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 8bit

From: Xiubo Li <xiubo.li@clyso.com>

A file closed after reading is checked again only at
caps_wanted_delay_max; the check at caps_wanted_delay_min is for files
holding write caps.  Until then the MDS keeps Fr in our 'wanted', and a
writer elsewhere stays in MIX without Fb for up to 60 s after one
"tail" of the file here.

Queue a closed regular file for the check at caps_wanted_delay_min
also when the MDS has Fr or a write cap in the 'wanted' of one of its
caps and we hold no Fc from that MDS: the files for which "ceph: tell
the MDS when a closed file no longer wants Fr or Fw" sends a message.
ceph_check_caps() does the same for such a file whose Fc was revoked
after ceph_put_fmode() left it alone.

Same test as in that patch:

  +--------------+---------------+----------------------------------+
  |              | before "tail" | after "tail"                     |
  | kernel       | ops/s         | ops/s                            |
  +--------------+---------------+----------------------------------+
  | before       | ~120,000      | ~85, as long as the test ran     |
  | that patch   | ~120,000      | ~110,000, from 60 s after "tail" |
  | this patch   | ~115,000      | ~120,000, from 10 s after "tail" |
  +--------------+---------------+----------------------------------+

Reported-by: PATRICK BÉGOU <patrick.begou@univ-grenoble-alpes.fr>
Link: https://tracker.ceph.com/issues/83627
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c | 41 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 36fe836a5639..6304991cc3d6 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -2652,6 +2652,26 @@ static bool mds_wants_unused_file_caps(int issued, int mds_wanted, int want)
 	return mds_wanted & ~want & (CEPH_CAP_ANY_WR | CEPH_CAP_FILE_RD);
 }
 
+/*
+ * The same for a closed file, per cap, as ceph_check_caps() looks at
+ * it: Fc from one mds does not tell another one what we want.
+ *
+ * Caller holds i_ceph_lock
+ */
+static bool __ceph_mds_wants_unused_file_caps(struct ceph_inode_info *ci)
+{
+	struct rb_node *p;
+
+	for (p = rb_first(&ci->i_caps); p; p = rb_next(p)) {
+		struct ceph_cap *cap = rb_entry(p, struct ceph_cap, ci_node);
+
+		if (mds_wants_unused_file_caps(cap->issued, cap->mds_wanted,
+					       0))
+			return true;
+	}
+	return false;
+}
+
 /*
  * Swiss army knife function to examine currently used and wanted
  * versus held caps.  Release, flush, ack revoked caps to mds as
@@ -3014,6 +3034,19 @@ void ceph_check_caps(struct ceph_inode_info *ci, int flags)
 		goto retry; /* retake i_ceph_lock and restart our cap scan. */
 	}
 
+	/*
+	 * A closed file that ceph_put_fmode() left alone as we held Fc, and
+	 * that no longer has it, maybe revoked before the file stopped
+	 * wanting its caps: the MDS may still have Fr in our 'wanted'.
+	 * Queue it for the idle check, as ceph_put_fmode() would have.
+	 */
+	if (S_ISREG(inode->i_mode) && !__ceph_is_file_opened(ci) &&
+	    !test_bit(CEPH_I_IDLE_CHECK_BIT, &ci->i_ceph_flags) &&
+	    __ceph_mds_wants_unused_file_caps(ci))
+		__cap_delay_requeue_idle(mdsc, ci,
+					 time_after(ci->i_last_rd, ci->i_last_wr) ?
+					 ci->i_last_rd : ci->i_last_wr);
+
 	/* periodically re-calculate caps wanted by open files */
 	if (__ceph_is_any_real_caps(ci) &&
 	    list_empty(&ci->i_cap_delay_list)) {
@@ -5920,9 +5953,15 @@ void ceph_put_fmode(struct ceph_inode_info *ci, int fmode, int count)
 		 * the exclusive caps from us first when another client
 		 * looks at the file, e.g. stats a file we just created.
 		 * Check again after caps_wanted_delay_min instead.
+		 *
+		 * The same goes for a file the MDS still thinks we read:
+		 * it keeps the filelock in MIX, and a writer on another
+		 * client has no Fb, until ceph_check_caps() tells it we
+		 * don't (see mds_wants_unused_file_caps()).
 		 */
 		if (S_ISREG(ci->netfs.inode.i_mode) &&
-		    (__ceph_caps_issued(ci, NULL) & CEPH_CAP_ANY_WR))
+		    ((__ceph_caps_issued(ci, NULL) & CEPH_CAP_ANY_WR) ||
+		     __ceph_mds_wants_unused_file_caps(ci)))
 			__cap_delay_requeue_idle(mdsc, ci, jiffies);
 	}
 	spin_unlock(&ci->i_ceph_lock);

-- 
2.53.0


