Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907117;
	b=nN44t9SuCA8smyY/zHTd7gWxVM2VGP0WdNAPatRrmJjK98LEmPSrVjFJ6f+5+mWBiyv9
	 4A/Xl1f06mzNhixHPzXcGWobOsbtPxWxAQYJqIhZzXn1g5w2ms0MXYergYXs+XoNe9ba5
	 2msKjQzJX3HGJvaS6wOuTmONORj7Qea5j8pDjTDpRikfUIbOseE3Q2MD5jBVRpmEaWGwf
	 8MeOhnlH0fTG6he16TxykxsOUQ1Bk5CEomvOPKDeuHX1YKcW9yfMttsP4XC98QJk44d/Z
	 TuwH5A5I0OcLrE59YQo+YIVqaYD2gXueOAteksyjV23vX6Or9QZ96nZRyzvHY/01ZSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gngGm0FmPzXonjjl0plavAHinuxICJT9jow2uYgkxJw=;
	b=I/5set+Uy3vUCFbIxyYUZdQ12NKEwQry3q7CQabcwBQtKYptE4KZ796cbHCy8w/elzox
	 6qc1Y1AoevF5imKYCq1WVuYaNYsgUe1UAdAjJiAHvJqXd2ne6Du6Xw8bmt9E2YoMqwIbZ
	 3W2I2iPbqtlbiQ21cRU5r2d7XED7Yb8r0Y5fDbWps4+oDrcef6EFm2fbO96+lJuQB09IN
	 cRP5xCxOtiKvgDLAldZx8TPqSuzOamBdvAQLGMR8Y+y1GJQgI2oxZObvMh1JSdMaWm6WY
	 XCF87YEkW5++4EonK41u9f6CtrIBggFRRaHC56Fr7ZJx8wDtyzhiMpHQFk9dbE55HOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sz3cDlMG;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4835E606A31A
	for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 02:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4835E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sz3cDlMG
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f242854902so285288b3a.1
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 18:38:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907116; x=1798511916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gngGm0FmPzXonjjl0plavAHinuxICJT9jow2uYgkxJw=;
        b=sz3cDlMGRvqA4WrM2JYoVTWKYtDwwrcQVyuwm93E6mSF7MW8Tx1JTeMm2rOcsox0ht
         +FSW7G5IH2myGc6uo6/J4NVnbPIpGYVSx20bhtjNFyKdn4WiWNQSBrqa6RZRsp4Iu295
         iinkbF03inRB9a4olGNPBljY1Tno+ZoKJs8LgYnX6Geb2YZ3AWvZ1cHaKwyx5wi3M+eJ
         KC67ldcDl/HlqyUJawHUVOdltSXP5/MvO450Lam4JiGY2ukjk3gOVAQV3Bzk5GEITtk5
         tz40VraLWt74/7YcpfiAO5KCpIEsAnc0TCcqbTIdbLZKAPLIX/NiCb0QPFcyizSVIsqi
         p5lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907116; x=1798511916;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gngGm0FmPzXonjjl0plavAHinuxICJT9jow2uYgkxJw=;
        b=DaLKnze5AKpHkVWWk2Ed+aQaPe0MiKxzt+cnJv2L8M4SshWlI91EbY0v6WHyKbuO7a
         SZAzevxfvJ6QzHs+CRho2Rn+Lmt9SOM6eYOeTI5gjfclSLspuNg9VMzqjsJiH3rqKZAY
         TMCx86z3GN992vqt+UlUmzPKwpTfQwlTmNzD+ZfnYnZ5CI8rVUJGC8snDhkRSCUA3Qjj
         vNfRojDlK/q1nsz8T+84XZ+tHsnroAw1A5Zo/OyrEDo8NnYTgBd3CBnDIKgd4wSJHzRX
         h7xIkileNjWh17qe1IdnQIos9WWlYC6nPEseZb58BzLzJHWZ5kUleM/jZqPADb9Hxhjs
         cXqA==
X-Forwarded-Encrypted: i=1; AL+hErGP5SfiA8ytJXRcpSK6zFXtVD1EssbUi9VHTmbMZaKSO2rCFC1cwDng6w+V80xD68qsnRKHEwK5tl2i@vger.kernel.org
X-Gm-Message-State: AB4q+uEqWy4Qge9DnEaSnfiHVl+PpE++0N1Db8c+DL1RJUo5Z2NK7Vzk
	+kPqMqOFwVMtcdBK6J/gDsuljEaDhPzxccT0BedWxCkNG76tSs5enWv1
X-Gm-Gg: AZFdTZejbxbdAva5Dsf+G8AUPRNlD6RVWEm6dWQbDS+tK7QWOvmKU+kwEhEaQnLnrC/
	PzA5AXsU8pBBcL1nEq6nahpc0pMS10F97VhPG1dMLDrz34uPjtDkmGYTtSLMhEU5dLoL21vaUK7
	wFPmn4Aleq9weIOnphMoPR1i0Hj9o3ztv1W2ourdIPFXqy7uOPcTMH+CYhTd1N8jSLYgSvES+Q1
	MEKL4HthlqCe+Njd5FhG7OPl+ltpYl2b5rTgtF/jUc+MAwtocsqN3WNnItZVFdguZUv5OY9devW
	2BgHlFcNW91hK6IYs2pGs8y0XMOO0IZMzcr92u0rdfRN0ohFm0nkUQTOfRICK2gX5BQ6SNj+R66
	DaHsZE0Cr/gjNTJTBuBEyxJq1QfG2eoATZC2vBo/84nXYCJKjvT7A5lossYtbBL352GVPKkXnNe
	o7TDAIC2djnbxfnPf6l3hfzJsV8afm3qtDsZrS+JZFJ8H0/Wnb6F6icKSYj3GF6ZxveHLYZ3/wZ
	cFybt+WrXp07ib4/gml84MyZUkyQ1wuMSl5wtucc6o7YVlNauiS8Scrafoeg4vEa9ZCL7Wb0jUT
	UxCmmx1fFe6HPoJ6ouvSJzfr6tKtYgBARTSHDlrvC3W1NvauvjNgm3Y8y5igMypDhA+0ASzRXpd
	OJjGMTAiirfu+3NxWO8lMUw==
X-Received: by 2002:a05:6a00:4654:b0:8d8:35fe:f54 with SMTP id d2e1a72fcca58-8f274d7997cmr622761b3a.32.1797907115917;
        Mon, 21 Dec 2026 18:38:35 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm6863295b3a.25.2026.12.21.18.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:38:35 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH v2] ceph: don't BUG in ceph_dirty_folio() without a head snap context
Date: Tue, 22 Dec 2026 10:38:31 +0800
Message-ID: <20261222023831.3389607-1-zong.carry@gmail.com>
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

When a pinned write (such as a synchronous or AIO O_DIRECT read into a
MAP_SHARED CephFS mapping) races with writeback or cap flush completion,
the last wrbuffer reference and ci->i_head_snapc can be dropped even
while Fb is still issued and no caps are dirty or flushing.  When the
pinned write finishes and marks the folio dirty via
folio_mark_dirty_lock(), ceph_dirty_folio() sees no pending capsnap and
ci->i_head_snapc == NULL, hitting BUG_ON(!ci->i_head_snapc) while
holding ci->i_ceph_lock.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, KASAN) with
concurrent O_DIRECT pread() into a MAP_SHARED CephFS buffer and
msync()/fsync():

  kernel BUG at fs/ceph/addr.c:110!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:ceph_dirty_folio+0x429/0x4e0
  Call Trace:
   folio_mark_dirty+0xc9/0x190
   folio_mark_dirty_lock+0x51/0x80
   put_bvecs+0x133/0x1b0
   ceph_direct_read_write+0x1af1/0x2770

Instead of calling BUG_ON(), drop ci->i_ceph_lock, log a rate-limited
warning, record -EIO on the mapping, and return false.  Move
atomic64_inc(&mdsc->dirty_folios) below the snap context check so the
early exit does not perturb dirty_folios or delay umount.

On this fallback path, the newly written data is not written back to the
OSD; the folio stays uptodate and clean in the page cache with the new
data, so local reads on this client continue to see it until it is
reclaimed.  On current testing, fdatasync() and msync() return -EIO
after the error is recorded, while fsync() returns 0 (patch 1 of the
"ceph: writeback and page cache fixes" series addresses that).

Tested against the O_DIRECT-into-MAP_SHARED reproducer on v7.4-rc5+
(d14d00a5fea1): in 100 runs the race was hit three times, each logging
the new warning instead of hitting BUG_ON(), and the filesystem
unmounted normally afterwards.  Xiubo Li also reproduced the BUG on
ceph-client testing (52117d176e39) with synchronous and AIO O_DIRECT
reads and confirmed that this change stops it; see Link: below.

Fixes: 5dda377cf0a6 ("ceph: set i_head_snapc when getting CEPH_CAP_FILE_WR reference")
Link: https://lore.kernel.org/ceph-devel/68fa9cf8-e86d-4014-b890-20cd390e8de9@clyso.com/
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
Thanks to Xiubo for reproducing this on testing with sync and AIO
O_DIRECT reads, pointing out that Fb is still issued when i_head_snapc
is dropped, and preparing the follow-up patches on top.

v2 (per Xiubo Li's review):
  - Dropped the v1 claim that the data is lost either way once the caps
    are gone: Fb is still issued here.  Xiubo's follow-up patches retake
    the head snap context in that case instead of dropping the write.
  - Sent as a standalone patch instead of inline in the writeback
    series thread.  The code is unchanged apart from the comment, so
    the 100-run result above was obtained with v1 and Xiubo's
    follow-up patches still apply on top.
  - Removed "DMA" from the comment (any pinned write can get here) and
    said that i_head_snapc goes away at the end of writeback or at the
    cap flush ack.
  - Changelog now notes that Fb may still be issued, that fsync()
    returns 0 on current testing while fdatasync() and msync() return
    -EIO, and that the folio stays uptodate and clean in the page cache
    until reclaimed.
  - Added Link: to the review.
  - v1: https://lore.kernel.org/ceph-devel/20261219134045.3863533-1-zong.carry@gmail.com/

 fs/ceph/addr.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 66aeb41d0a73..09b94042aa59 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -255,8 +255,6 @@ static bool ceph_dirty_folio(struct address_space *mapping, struct folio *folio)
 		return false;
 	}
 
-	atomic64_inc(&mdsc->dirty_folios);
-
 	ci = ceph_inode(inode);
 
 	/* dirty the head */
@@ -268,11 +266,23 @@ static bool ceph_dirty_folio(struct address_space *mapping, struct folio *folio)
 						ci_item);
 		snapc = ceph_get_snap_context(capsnap->context);
 		capsnap->dirty_pages++;
-	} else {
-		BUG_ON(!ci->i_head_snapc);
+	} else if (ci->i_head_snapc) {
 		snapc = ceph_get_snap_context(ci->i_head_snapc);
 		++ci->i_wrbuffer_ref_head;
+	} else {
+		/*
+		 * A pinned folio can be redirtied after writeback or cap flush
+		 * dropped the last reference to i_head_snapc.  Without a snap
+		 * context it cannot be written back here; report the error.
+		 */
+		spin_unlock(&ci->i_ceph_lock);
+		pr_warn_ratelimited_client(cl,
+					   "%llx.%llx idx %lu dirtied without a snap context, dropping\n",
+					   ceph_vinop(inode), folio->index);
+		mapping_set_error(mapping, -EIO);
+		return false;
 	}
+	atomic64_inc(&mdsc->dirty_folios);
 	if (ci->i_wrbuffer_ref == 0)
 		ihold(inode);
 	++ci->i_wrbuffer_ref;

base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
-- 
2.49.0

