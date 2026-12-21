Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857863;
	b=bwebu5iooUgB22IB4VELh06ltmYIvv+oOAb+4fSsAbu6YTSyqxZ14+CNgukOjWDx7lA8
	 91SMvMeGsxPkAQ0JgOHwaenKO/w7Hubmk7ADpVdOugYIsq0q7NEczuzbl+B77lli5GX2Z
	 ghg9834WCJu01DoQ7iVhi6fWCI1kmuXa5zrv5j5pMfl3CVXBg0J2JDZsXHkmseWYH0hex
	 9L7W6gHLpT9YCaNg7o/tjEBT5L8x7wECkB+8bup8mYLWzt1efA/jGHiyGjp4q5WxEt9Te
	 4n7AFMmH+5Nc/6ZektQ0G62+WTVLNLg91/LYfB4ZyftUv32/Qgi9j6AGnNkR7IGqvgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0g7V7WUFDwHrdpIdA3KoLCMls3aKEl90eR7QitLMBdE=;
	b=RzJREaDBcpoIzUwh3++pq511MCE5S+7z1A3uFcUydMLNQ7swVbsz1xatnV/YmaZfKT0v
	 lOHabZdqAxx+rQxlxeRpdbccEZ/HbQriWATVvCNZg9eC1+wkGHo4T+y+ZA/SaFoS/PqGC
	 N0z7w4C7hFMsQlolTATdlFeJY43ovH5Y9SIu3AWv2QsOh+fvVCLNnc5TVIZcIjJrefB5V
	 Nsm9UeWZaoKOubiGVFn6MdMLxAiy4bEDQCEiBycAGNeUj4X/Hj+lp856mkUBa1ozANI88
	 fIiGdT7PAu+nIxsO1ptfZva+3pmwtYT1Z8MUtPQ1Yy3kRyoiZ62+SExeMN3lbhfr6gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=FgDiC49F;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBCD606A333
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 12:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDBCD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=FgDiC49F
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so157742f8f.0
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 04:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797857861; x=1798462661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0g7V7WUFDwHrdpIdA3KoLCMls3aKEl90eR7QitLMBdE=;
        b=FgDiC49FdT1jucojb7eEhRW5BJQvXLjpnBzKv/bcNaipwlSC0jY+HfJ7ZvhWIZxFZ3
         djCq0WHkeb7iT7247hBvQILV1FydATgE333blbZvJdpNQq7OSlob9uFr9e82CFevSmEi
         yj5/eRXgk57nU4h5QMr94K+DCtPFZEL3THkUWe6lOougHUeX/pPSPwtJPfIawiVKRVqV
         6wpSvEHsmP5aXabp501Tw6eZ9PmrSDl+wLkPpjxWfPjTyGQcyBLjJ9hDgRNpNUdztlhw
         UozMYrh9/9D18/C4/jdkDhy+nLf42CIPl9a4DZFh4PGLYG0oeWywAOWTe53iPrEu198W
         jW9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857861; x=1798462661;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0g7V7WUFDwHrdpIdA3KoLCMls3aKEl90eR7QitLMBdE=;
        b=dHb2jdEhTHtH4mxdz/Rl4N5BPU2Kw7mPQtzsdvHIrLJATiEdFUFZVbYyGMr2PtCapA
         lCnHennNMOPMXacMXLva49yJk3edQ/YbmQWyRMAuoaQ5kEljvDVaGITEr4RLKHba1yEm
         jyYMnjS2K77anEncQHISkRCvBVTYrREIPe7U9Jah4voyaqPEjj84cRgpWV4fsTdu1vJS
         9vKGv3bN0rHSE25Ww7PsjXgfH4KUWXB+2vXGJqZmoR3nBebtbNDkL0CXZoVFq+Mt5uUO
         AhmBUc1i0hgF7pvdndeYEJqHqLt/tW/t+mzGmvbXCdF7oLjH7/mnwofgYnawO1ClgQmS
         8IMg==
X-Forwarded-Encrypted: i=1; AL+hErEcbjEXHXWvbpxcQ+EyEGrRoxGrhaLiJJCif8DpaEXqrTRACsMkRCjC4tv/ImEDaSryYmUgr3Ce+DsI@vger.kernel.org
X-Gm-Message-State: AB4q+uGW1iH1uAtN/wUGg/JlUWEtFfJ23CYlZlj5+cx2nyNbyS9JaPeR
	xONUmVyujyrGA8LfMXVGcHvXSS6xnQZjFqpbD02f4WegSE0hHRNfc+PJiARx33jJY2M=
X-Gm-Gg: AZFdTZdTa2PKbIuNRiAYx7s6HpqusxDhKd8GQlSIf9bc/Z0UieeaZlx36ysjPXlyRCZ
	0W2VioHPDIxT4uehLP66heAZqGnGW/32nYSOdwaH0hjhFtcIFWTatsHu1khbW+nHD4zj6MOtnMq
	IYdJE2Ovf0NNEAADahb4kpyosWGn802ltLK8fycWnfWp6RzF0w/9oSnEb7wGAKPZUk9iXY2UOGK
	Nnte/Nf+1WXqFhwhdLEeC8KCm7OPDheTgRJlkKFVA9U2GQafRN84jPxpPsFMTBY6onLy7J6kLhZ
	gGKXmZC91tu3Iut37Fj2YZxIM57rWtq+ew8lWtxX/eDloFHbcb0g+nocNTurvPDhLOAJkayptFh
	wiAtN5Ajwg7wtIDxHvX1pmyyvwYQrKClfX/WI+4P58ETgpEp49IXY6GKiApjQaObfISjNo3UuCP
	84lRtaRbZpj0Ml+EoHt9cMynE4Z5iE5EpbVs+r+oQwDws5OnMZZUB5N0RYAEc4EumxxD09/0eNR
	9U6FJQ501/MVMzfhorH5MmgECYB1bUZiKmF9aopoh+yDQCG/vgxIYRQtqxwpGIpCZk+L1kj9ke7
	G9b+z6mvSL2xmfvDsE3hzS9U98SQ0xlnim9d001iqQxIbbD/iX3izjjBsiXZCF1KadP+wTeZmth
	oT/Tc3DQFM+6XjezJrUHT+WrysBgSI/qVDQ7n4JiMeHdDe8pJgvs=
X-Received: by 2002:a5d:5f81:0:b0:4ef:deb3:1045 with SMTP id ffacd0b85a97d-4efdeb3134cmr3989199f8f.16.1797857861336;
        Mon, 21 Dec 2026 04:57:41 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm407464f8f.48.2026.12.21.04.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:57:41 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v2] ceph: skip alias lookup when trimming non-directory caps
Date: Mon, 21 Dec 2026 13:57:36 +0100
Message-ID: <20261221125736.768025-1-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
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

drop_negative_children() only does anything for directories; for
other inodes it returns true unconditionally.  The d_find_any_alias()
and dput() pair around it is therefore pure overhead for regular
files: an extra `i_lock`, a dget()/dput(), and a ceph_d_delete()
check for zero-refcount dentries.

Only look up aliases for directories and prune other inodes
directly.  d_prune_aliases() kills the same dentries either way.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
Link to v1: https://lore.kernel.org/ceph-devel/20260907212325.508739-1-max.kellermann@ionos.com/

v2:
- rebased onto 6ce5143eea05 ("ceph: keep the inode, not the name, when
  a dentry lease expires"), keeping its pruned flag and the
  CEPH_I_EVICT_ON_FINAL_IPUT_BIT handling
- a directory without an alias counts as pruned now, as everywhere
  since that commit
- dropped the "side effect" paragraph: since that commit, an inode
  without an alias counts as trimmed anyway
---
 fs/ceph/mds_client.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208accd422..86a031c6bd53 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -2372,26 +2372,26 @@ static int trim_caps_cb(struct inode *inode, int mds, void *arg)
 		ceph_remove_cap(mdsc, cap, ci, true);
 		(*remaining)--;
 	} else {
-		struct dentry *dentry;
-		bool pruned = false;
+		bool pruned = true;
 
 		/* try dropping referring dentries */
 		spin_unlock(&ci->i_ceph_lock);
-		dentry = d_find_any_alias(inode);
-		if (!dentry) {
-			/* nothing refers to it in the first place */
-			pruned = true;
-		} else if (drop_negative_children(dentry)) {
-			dput(dentry);
-			d_prune_aliases(inode);
-			pruned = true;
-		} else {
-			dput(dentry);
+		if (S_ISDIR(inode->i_mode)) {
+			struct dentry *dentry = d_find_any_alias(inode);
+
+			/* without an alias, nothing refers to it */
+			if (dentry) {
+				pruned = drop_negative_children(dentry);
+				dput(dentry);
+			}
 		}
 
 		if (pruned) {
 			int count;
 
+			/* the iterator's reference is enough to prune aliases */
+			d_prune_aliases(inode);
+
 			/*
 			 * ceph_drop_inode() keeps a regular file's inode
 			 * alive while it still has cached pages, so pruning
-- 
2.53.0

