Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839568;
	b=KFSINyw+svDIMl//Q7O8NNinQsqMURvI0MnCwHKQGb3EKktgmdfz3dQiJb7SId0ZWa4q
	 BtqPtO9zy5A1CPdl47uefcHPKqV/PqqD/eIx3/QyokjjqEbidwhpZOKqCueCqhiWuq157
	 6hrDmpnTqJ77HVzkWGlN8yoafqh8ZGXxgIc4bNi3mLCnGePKaArbeIpQ215e89DY3MsIq
	 pfrkAKzCLBUcScCu9lEkieJ/xMByM67GF4q/bas7k/Rv17NUGY9L0vym8ReORHkI1puFh
	 zsD8VFORiB6jnBTQT0hwAFpu98a1dqjzULZwidzTfxDzIaWKbKHSa3sXCZQvYPxU3DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nwVJBmLNau9bQ6vUGmrTqDzgYFQrzjrLN/3mwiCOgp8=;
	b=RER73WfAFd0EUqtgwEjXl6JOvEtNZNCLcptv2rWZJUUhf7jzIQLxqeUq5xWqg3g0t7Az
	 pohHgc9UC5UGHTdk+hkePntC0wYx23A8/JEUeJ8hORvVER9Gd/c4CFpY/FVLqb7rcrMlL
	 58hU1uwKs+WbqwuFkqLvabBFXvoMniglnTZhJtFP1o8LOLBnfJLoUNEarwam8jcjv6dSB
	 Z+NmCe6V5GnkzK0ODaVz9ki5vYkmhGx7ALY6Kp0vV07DCm8D+LEdeG+CDgGPodNf9nJaK
	 9EzTU0wgHzlLnMEBt5BhgTfH1PrbaDe+88ArWOpE/ZMcAb9/oT85KbvQttU/cihccqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GVy0Ieu5;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DD6606DEB2
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18DD6606DEB2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GVy0Ieu5
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so417806f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839566; x=1798444366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nwVJBmLNau9bQ6vUGmrTqDzgYFQrzjrLN/3mwiCOgp8=;
        b=GVy0Ieu5HuFpDhURurGszG/1qlTwFMdLAeWZuYH356cPlXbeB4S+X20I7qzGr9RJzu
         0J0NJmSclacRpwE6qevTtRwXvBHEobToedmCEuw+7zFYHZUDjpCrXzQoU5GTeOIC8pbm
         UUrCD+awSwXCAUjhmw3N8219Sb3h0CogG2Lcn3TrQEm8uHQYNM8mhdVs10nbGI7X2sAm
         4yaWlVzUu4VKvCBqs8/8zuq3sDO63LXmlYCuLbcmWkxx2a+oA3uABmN1xDEF0XYSjYmr
         6GbihkuXoOcqdt5K2IePoQh8DZKZdjTqDDVoaMseQd+8nklp7K2lgUGYGPqrUsEzlleG
         7S6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839566; x=1798444366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nwVJBmLNau9bQ6vUGmrTqDzgYFQrzjrLN/3mwiCOgp8=;
        b=inX+23ptyFZyQBt/xy8+9NJYNRPQOCfJAEsNpCA2E+uNWTCPtk1IUwVIQZzkDc88TP
         J5HS0Z/VrHS5NoSUZDJNoNFEVEZ2c5WEZkjrxrGVuCbkt9A3EpmMrVL5giIbkcBvVtfg
         IBPB1b+aUuRDa+SQ0snmDjZe+Bnn9d+lYKR4RDbnAIvlMEu8bjDmFPZOjnP3DNU3Rkcu
         x1CETj0mGjVWjuy8cFU2v62Ag6E9z0wSL+ccIHHNr3fcrLi6Oak7Z+Mgz00n4ib3/Ckb
         iuQmbaQgKxIrui8MzZFe8EUHeNiZJLzmB2hEpFVkfzI3/nZyGo3lMg849T5mKfrF6nok
         XfEA==
X-Forwarded-Encrypted: i=1; AL+hErEMaFQvch7Zg4H0O/ubjlkcqSTynETCy7Pixm5D4EVUhPnBT5fO90xjgYZUo9n8fanzyxOpJOSwFzCY@vger.kernel.org
X-Gm-Message-State: AB4q+uGJTcadFy4zBpu+fJAjZNl1xeLubt7zJ08GyTjdQ+Da2BYGrJds
	kohb4l/cRsrMz00hHHMpwYQLjhFuJI5fJ4eZM29gH7CFGb8EqXQvzNfMK11KbeGXHgudjIGbsmZ
	dAxIz95c=
X-Gm-Gg: AZFdTZdHnzu/9y4fKgdqwzL50t/Xt+t5tznf6UU9GbdrpnUtXfv9wHCshsL2iP7PlgN
	0+SPbdCSQwtVNIoAFggVCy601hKUrwFhy/42349AowOu9mDlFQK67LWQ/THsPwXjBYL209BMIrI
	O5W0819/HUAAhaG/h0bnDv2Z5wQKKmvtPMbJrpOZOm0GvtLvWA3ugnONk1SJVWE/DYevKrQj1aT
	Us9eRG/mruGFLO5Av2N3aw2FWvjqq+L7GhUyS+M8IYz6q6D6CUtPqp3QnAT+mHBz+1CAFIia2Kc
	S5m7sAIYICk+Qm1upvyqkO5NJcA+tBsCaRqWCsgQujNK6PPgxDzBXhFs70qs6fbFbwUBnHHYSCc
	7AeLDrD+eOFz14Xgc3AbTv9nUuK8zBuUbK09y8/vJTBzHExwWT9SD9KkBuPVjHjpNvUYB4NSnMk
	zTY7lEiG3+AndqMK/DBBZW27lNxP7AmIwTdANv7WF8MKaV/R1PZFOWwMquZjriSIZbZnHDUOpJ7
	TMgk5WK8vLJkdYMeEl4l7kl4X7U2ImwL0Bug1bVd/ZPymNvm6y9pMaKT7YEVyDFa34O4dgMS3mb
	gev6yXyOSrliUc2yKukg8wXJdfspY3SNHtM4AM5Oa1P62tl1yLg2UNOPaYjNiNVBmFSmUizqUqb
	EsPcywp3Ogvbl6gvmU6WG0Jl5aFBFJRB07xefMwUfk25gPDwCIoxSR2OXdJa4+EJqDCBTRuo=
X-Received: by 2002:a05:600c:6290:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bdb28c28e4mr105631455e9.22.1797839566493;
        Sun, 20 Dec 2026 23:52:46 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:46 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 29/64] ceph: account cap flushing by the flushing caps, not the list
Date: Mon, 21 Dec 2026 08:51:34 +0100
Message-ID: <20261221075220.308494-30-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

__ceph_flush_snaps() puts an inode on the s_cap_flushing list for a
FLUSHSNAP without taking the inode reference or counting it in
num_cap_flushing, which both belong to i_flushing_caps.  But
ceph_purge_inode_cap() drops that reference whenever the inode is on
the list, so purging a pending FLUSHSNAP puts an inode reference that
was never taken.  __mark_caps_flushing() likewise skips counting an
inode that a FLUSHSNAP already put on the list.

Key the reference and the counter on i_flushing_caps, and still take
the inode off the list and report -EIO when only a FLUSHSNAP is purged.

Fixes: 0e2943878942 ("ceph: unify cap flush and snapcap flush")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 452b00f99e19..6b4c3b516395 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -2094,7 +2094,7 @@ static u64 __mark_caps_flushing(struct inode *inode,
 	struct ceph_client *cl = ceph_inode_to_client(inode);
 	struct ceph_inode_info *ci = ceph_inode(inode);
 	struct ceph_cap_flush *cf = NULL;
-	int flushing;
+	int flushing, was_flushing;
 
 	lockdep_assert_held(&ci->i_ceph_lock);
 	BUG_ON(ci->i_dirty_caps == 0);
@@ -2102,6 +2102,7 @@ static u64 __mark_caps_flushing(struct inode *inode,
 	BUG_ON(!ci->i_prealloc_cap_flush);
 
 	flushing = ci->i_dirty_caps;
+	was_flushing = ci->i_flushing_caps;
 	doutc(cl, "flushing %s, flushing_caps %s -> %s\n",
 	      ceph_cap_string(flushing),
 	      ceph_cap_string(ci->i_flushing_caps),
@@ -2122,10 +2123,11 @@ static u64 __mark_caps_flushing(struct inode *inode,
 	list_add_tail(&cf->g_list, &mdsc->cap_flush_list);
 	*oldest_flush_tid = __get_oldest_flush_tid(mdsc);
 
-	if (list_empty(&ci->i_flushing_item)) {
+	/* a FLUSHSNAP may have added it already */
+	if (list_empty(&ci->i_flushing_item))
 		list_add_tail(&ci->i_flushing_item, &session->s_cap_flushing);
+	if (!was_flushing)
 		mdsc->num_cap_flushing++;
-	}
 	spin_unlock(&mdsc->cap_dirty_lock);
 
 	list_add_tail(&cf->i_list, &ci->i_cap_flush_list);
@@ -5524,7 +5526,7 @@ int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invali
 	struct ceph_client *cl = fsc->client;
 	struct ceph_inode_info *ci = ceph_inode(inode);
 	bool is_auth;
-	bool dirty_dropped = false;
+	bool dirty_dropped = false, snap_dropped = false;
 	int iputs = 0;
 
 	lockdep_assert_held(&ci->i_ceph_lock);
@@ -5553,7 +5555,9 @@ int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invali
 			/* the callers wake cap_flushing_wq */
 			__detach_cap_flush_from_mdsc(mdsc, cf);
 			list_del_init(&cf->i_list);
-			if (!cf->is_capsnap)
+			if (cf->is_capsnap)
+				snap_dropped = true;
+			else
 				ceph_free_cap_flush(cf);
 		}
 
@@ -5566,16 +5570,17 @@ int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invali
 			list_del_init(&ci->i_dirty_item);
 			dirty_dropped = true;
 		}
-		if (!list_empty(&ci->i_flushing_item)) {
+		if (ci->i_flushing_caps) {
 			pr_warn_ratelimited_client(cl,
 				" dropping dirty+flushing %s state for %p %llx.%llx\n",
 				ceph_cap_string(ci->i_flushing_caps),
 				inode, ceph_vinop(inode));
 			ci->i_flushing_caps = 0;
-			list_del_init(&ci->i_flushing_item);
 			mdsc->num_cap_flushing--;
 			dirty_dropped = true;
 		}
+		/* also if only a FLUSHSNAP put it there */
+		list_del_init(&ci->i_flushing_item);
 		spin_unlock(&mdsc->cap_dirty_lock);
 
 		if (dirty_dropped) {
@@ -5589,6 +5594,9 @@ int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invali
 				ci->i_head_snapc = NULL;
 			}
 		}
+		/* also if only a FLUSHSNAP is lost */
+		if (snap_dropped)
+			mapping_set_error(inode->i_mapping, -EIO);
 
 		if (atomic_read(&ci->i_filelock_ref) > 0) {
 			/* make further file lock syscall return -EIO */
-- 
2.53.0

