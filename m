Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233093;
	b=cRzJZugyUJD1fwJ5LvS2TtD9sgtUr0+q5MUSJnWKDppU08enx0mz7umPKHr/ia1qckR6
	 pkyTHZ04FiKarLAMtYSAf+FvLEjfjHUnyEYboBSaWRb5ZKQVlVO9WIedISR8Cg9OF1c16
	 vFGkdRoztPqTHBPfExYWdRzLlzKojTkmv+6G1rwduU3kji7+xh1ZnQbdZiwfHgX+9PZ/A
	 MEErwfMq9KhLT92sdXHNS8qlr63Mcz3zOgZw5IbnVQ5HV2teHmZJVPYw0rM0iYdAbjNtD
	 G5E5ocaxXcImT9B6OPSwygT+hAFlY/f7nt1ZOtswZixyEk2iJTQmShDploL+8FpmyCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233093;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y16Rkjg+YIxfLtQGied30HzETldeulQwYX8PB7a3tf0=;
	b=GHDr22s7NRyNXIBYisRa335oHcCTDSs/tKDPlS9vIZQ8ylabe3YCDTA6K55bZZTfIum5
	 SsG+zUzJ+zLo7cmUot6+/VvSVdZxnvJ8Us5UQRd4O7zkfGlfaDKEZK3/X8qt0+zzIOmJ1
	 eZzlJMhmTB56jUU0S/XwUkv4ik59G12VI9UIKqE7qoOLfH27JRzCTo1rIGJMoeVxMs8J7
	 6AbdxLLoSIQsYVeNaAS2W7PDKUvnjYadiIWp0eOFUVQCYhYyE5y9/nMyf4vLAaKoOQ0qX
	 5GbwaQXrymeGK4J8GdpPQluAgydsiwMr4UwQGkAhYD0srWIghfswjiWDEuh7Uf6UEYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDX+OIVg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE09606A331;
	Mon, 14 Dec 2026 07:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDX+OIVg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797233093;
	b=DhBFpNOqEoEQs+W+/MJKRelhXGY3guMO7NlbgcrP2DwdttcHYOUkr90A/H14iOsejJwd
	 mNTIHUK770M35sHN9lCQ9k9fLyI8soB/V+MviMG7qfAp50GUhZgPUH55GP1HzoiiI6xQk
	 JUU/zUm7QPUDWUH97nJiVBK0HLRDvUsAbhYOkRhkkXuoYefV9dch2+eEBxTQRo57HFGDR
	 N2IHG9eChXCOs1pwEYAeS4qP7PHY0/GsSXX27dcPmoKQ1e3HlIJS6qFUiJ+8Gw9LUdQ1d
	 nVGqvMBFZSDCn9TGi9GJ3bK/iNuaa6n9D75aize/z9k4w0yuJoYBiNsQvOBatbsgxTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797233093;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y16Rkjg+YIxfLtQGied30HzETldeulQwYX8PB7a3tf0=;
	b=jqJz4os3f39t93DuN58GKxFwmLLaQp+3A9kefFdi6Yjz0X5+uCfcPONUK0v/NsLpMI9X
	 eZ57KP4m4XiKGStNrPHXVzoZQiO/uOHHYPpZK1H0tVmU30sWE5Tsw6pqgMRWYops4xoEb
	 VR19AN9t/axPJqgddvQgidSOR/aj3LqSzBbje/sHnAJzRrOP+hKfTvx52i7FWQS1mFJz8
	 IyfNeHjyVmAHhGpcBh05ouiZrtZ7UTd4Q97YpE5JiwUcVw+vYVjP1K4LzPZxXqwIplvFE
	 ptTokApQs5qwNzmUKfWbriN9MQj8ugoumLOsz6oWlMWMl6hB737xh3DzKoffOxSYKMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E2C4E1F01566;
	Mon, 14 Dec 2026 07:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233093;
	bh=y16Rkjg+YIxfLtQGied30HzETldeulQwYX8PB7a3tf0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZDX+OIVgrj0Ka4hdzytf9V6OLEQIjwLr1UPcB131WlLZPWeMnA0AjJ9pd7la1A+cN
	 2bhItP8Yk5kM+dawrlUt/t0kmal5ZWn3UKPkae9sZCdLKCu2sN/c2Zg7Ib4TVOeSeY
	 6MhipvIhI48BATfHZCmDcdEmLU6Rs/PQR6gbOct6D2itFZ5EEMgJPe+o/UC8o9jg/6
	 0melLd8Ueph4Rip30nkn/sBiV5sB41xUqPeTXKKfYD2UtGJS61uQEnjOFClrHVx98E
	 eJLrmGrbZT2m9c/pejaoDSV4sZ3/50+OM2JAfGkPqeJmIst//KZJlrNMk+oMdJqJaU
	 B/FCbFruLh9dw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6FB2D53A29;
	Mon, 14 Dec 2026 07:24:51 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Mon, 14 Dec 2026 08:24:45 +0100
Subject: [PATCH 2/2] ceph: keep the snapdir component when building a path
 from a disconnected snapdir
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
Message-Id: <20261214-ceph-snapdir-reconnect-v1-2-963eef9d7855@clyso.com>
References: <20261214-ceph-snapdir-reconnect-v1-0-963eef9d7855@clyso.com>
In-Reply-To: <20261214-ceph-snapdir-reconnect-v1-0-963eef9d7855@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797233087; l=2857;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=bCNFRtKPigBBbNOD/PLHX4OTaD31lhHwfMcuoTNhIr8=;
 b=1kogko/ke8CMcgrimcV4WhyLL0EQP/qwZsvcYxG57+qpuu9DuRMp+2Dx5l9IK3LglPRxFU4mz
 Pe1PqFL4FrxCfG7a5ZbQIJtC9V5CGcjHzf0DmfrCnrDYGApD28HL1TR
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

When open_by_handle_at() decodes the file handle of a snapshot (nfsd
uses the same exportfs code), exportfs reconnects it: ceph_get_parent()
returns the snapdir of the snapped directory, usually as a disconnected
dentry from d_obtain_alias(), and the snapshot name is then looked up
in that dentry.

ceph_mdsc_build_path() stops at the first IS_ROOT dentry.  For a
connected snapdir the loop skips the snapdir and emits an empty
component for it, so d/.snap/s1 is sent as "/s1" relative to d.  For a
disconnected snapdir the loop stops right after "s1", and since the
snapdir has the same ino as d, the MDS gets "s1" relative to d and looks
up the name in the head directory instead of its snapdir.

The lookup then fails with -ENOENT, and exportfs returns -ESTALE.  When
the MDS adds a null dentry trace to that reply, its dir is the head
inode while req->r_parent is the snapdir: ceph_fill_trace() warns
"reply dir mismatch" and then hits BUG_ON(ceph_snap(dir) != dvino.snap).

Emit the empty component when the walk ends at a snapdir dentry, so the
path is the same whether the snapdir is connected or not.

Reproducer: take the file handle of dir/.snap/snap with
name_to_handle_at(), then open_by_handle_at() it on a fresh mount.

Tested on a KASAN build of ceph-client testing against a vstart
cluster: without this patch the decode on a fresh mount hit the
BUG_ON in two runs and failed with ESTALE in a third; with it the
path is sent as "/<snap>" relative to the dir, the handle opens on a
fresh mount, also after .snap was decoded first, and nfsd re-exports
the snapshot across a server remount, all with a clean umount.

Fixes: 570df4e9c23f ("ceph: snapshot nfs re-export")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1f63ef0736de..d023ddab25b5 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3055,8 +3055,22 @@ char *ceph_mdsc_build_path(struct ceph_mds_client *mdsc, struct dentry *dentry,
 		cur = parent;
 
 		/* Are we at the root? */
-		if (IS_ROOT(cur))
+		if (IS_ROOT(cur)) {
+			/*
+			 * A disconnected snapdir dentry (from
+			 * ceph_get_parent() during an NFS or
+			 * open_by_handle_at() reconnect) is the root of its
+			 * tree.  It has the same ino as its directory, so
+			 * the path below it must still start with the empty
+			 * component that names the snapdir, as it does when
+			 * the snapdir is connected.
+			 */
+			inode = d_inode(cur);
+			if (for_wire && cur != dentry && inode &&
+			    ceph_snap(inode) == CEPH_SNAPDIR && --pos >= 0)
+				path[pos] = '/';
 			break;
+		}
 
 		/* Are we out of buffer? */
 		if (--pos < 0)

-- 
2.53.0


