Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233093;
	b=T6mUkxP1indaeRdbqQErcaXKW7ApJJrAmTkTKUGprivNw8YLp2HNrYMb2qXHj5O5vkmT
	 wTP71gLO4NlnqWsvPnbyzWLir5g6+oIzYd54ubQ/xhWvw/wNjncE8W0ZFt38IZyWUrXZq
	 QLC+G4QrnbsXl0pZbt1w+p5SMCyLpc2vokJLapuglIdbpD2y5CwD3Ow4qlKqXWjW1gXAO
	 9h7YgOQ0Sy91TnQ6Y9pIgb9BfD7JA3I5Va6w3Jwt84m38Iwymffd2GFHFTeyJYyn2fxD8
	 gUB7UJeLM7kv3WWMoT+VbP8h5IYr26dVSrDkX7T6GDLLEdt2X7SR8ygi/pENezOhLhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233093;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=+KVyRBs0zFaWCGmwvT8irlUTNCC/xVWU/00hkxZNsTI=;
	b=RRzOKlibQtREaDG1SbAfoa2/9bx0xoxMjENe+uQV/z2tkhlTKgv8zrn8rHVQcuouVN9v
	 vwsyscWd8PXSyK9twfNsic6OKKCVqCNshSDSF9JBUmtDYzZAaFrPK718LF/jYq5CMAw/u
	 mNHZxNYKr2jws+FRVl5UJI4/NDbqydCkB7O2keocn/fHczxpHrqsyGtDXcy9NaYMRjUIe
	 vHlgDLJmLN2C0dx2FjNTqmTrIjy17NXi7gBfTGWZ5wp4VCcbaKgLovwfATjSfpnQbYKB7
	 uM6PmhYgR00dTAH8c5NLVVg8ScMvBHwoQYXaFUT6gm4Qrtgqwi1rKj9v7ycC92dBNlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2igDN02;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A1D606A31D;
	Mon, 14 Dec 2026 07:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2igDN02
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797233092;
	b=ftdkSato0DQn5D3YxG/rmt9P7qCsm/6tudwVin2+Q/J92ZVHcH7xYRwvTcC6VzirQ7uZ
	 up1QA/EiPvT4Bs4xS0r3JFXDZyhJm5l3G/CpBI1VV2hHqtU0tNURcrbMpnACchIuCbBsN
	 PzilCBPeS1m+H6fJ0sH8hn2WkUrDlJZxPANWClEefd3FOxzjNkQijybbvZhMOUVW//Wfi
	 5loCPaCFdJl+2EvIq3XNDYcyCdWoYoXXjrExj4LDSWn9SwuKPciLS4z/AEG/oWP5rpfSX
	 O2V9R0A9qWRXsilHrlk/fBs9adNyey+FzDJHTNm/zJuW57G7Hnz0pXr9MRSylX7934A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797233092;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+KVyRBs0zFaWCGmwvT8irlUTNCC/xVWU/00hkxZNsTI=;
	b=3YFVqIH7dLuE/t08Ok0P8+2Q2Ip92dA9jgxsZGmukVmCkqlZdfoxEN14j6LI0vxQu6ad
	 ms66Dqntw3P/Yl6CWOe6hppMZnVUf1TLNxxqRbmkiTeKTUXvAQhN1gh8xXupgdVI3om1z
	 4fSyCn2JXOe2O3YW0iwWUDtyaEMYQfH62fpps0/grd6nfiNCzLBjmie/x2LuPBKQW+FiK
	 8BrZjgaZ/MSnW3CsXF7aY4cGqiw4m+sXnpyddOlE+goDnLdtSQi49TtyqxZ0OGLgpjufU
	 uf20rfV4v1LgUosFPiWV2ChP947c0X7ZeQjdMvGC24sjZnYL5H1H2ExII34iqlqETmQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C82A1F01569;
	Mon, 14 Dec 2026 07:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233092;
	bh=+KVyRBs0zFaWCGmwvT8irlUTNCC/xVWU/00hkxZNsTI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=J2igDN02ONhgL2+YtAdH9j0n8K9VsPnhS69n6zh81uQNNZeDk4Ct+v2r97CZFa1WX
	 vfTMOFNYZcg5xoO+zIwbfY6d127vzOJnJubtqegEl53JRcSmTNacLAA2ataCTcaJNn
	 2ssiENZggVyPIblalfBhTqUtnesrGOwDX3Y2JuNHvBep9sRNMBRm4YK3yg1WSA0Cvw
	 XAc0hfhuQVqZR2ugE+HCWPnFoo3ZvZrMyzNZOQSCG3VVzk+jailIydBh/2BxSVbdv8
	 U2k2n9Q+WoQlK+OyHfOSBbTp33wMtCQGPLviIHKUCcgvHr/hVGmv0ZCoMe/XM5A2EM
	 qGOSmC7YOMH3Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E86B53A25;
	Mon, 14 Dec 2026 07:24:50 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH 0/2] ceph: fix reconnecting snapshot file handles
Date: Mon, 14 Dec 2026 08:24:43 +0100
Message-Id: <20261214-ceph-snapdir-reconnect-v1-0-963eef9d7855@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMBCE4VcpezZgghTxVcRDupna9bANuyqF0
 nc3rccPZv6VHCZwunUrGb7iMmtDPHXEU9YngpRmSufUxxQvgVGn4JprEQsGnlXB75CGnnHNBWM
 EtXM1jLIc4fvjb/8Mrzbda7RtP0RV/gB6AAAA
X-Change-ID: 20261214-ceph-snapdir-reconnect-2b6ce8adef1e
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797233087; l=2046;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=h8kAbGTbXbVWATnofVeetQ6cFOCOxi+LyYyWLuw/1vM=;
 b=mGwU6NdB8yS4Cj1715xve7UAxtOVzMAbCgwREvtVwEsH/UClCnZK2Vi6AjJUroVnuQG9vRs8/
 eyVzLPEfcC3Dwpj+Vs/owFJAWF8qv0bGkh+BoCSO4l7aN+8qvpaSWwk
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

Decoding a CephFS snapshot file handle with open_by_handle_at(), or
through nfsd re-exporting CephFS, goes through exportfs reconnect:
ceph_get_parent() hands back the snapdir as a disconnected dentry and
the names are then looked up under it.  Two bugs on that path crash
the kernel.

Patch 1: when the snapdir inode already has an alias, ceph_lookup()
and ceph_atomic_open() drop the alias d_splice_alias() returned and
leak its reference.  The decode of a dir/.snap handle on a fresh
mount fails with ESTALE, a stat() of dir/.snap racing with it gets
ENOENT, and umount hits "Dentry ... {n=.snap} still in use" and the
BUG in generic_shutdown_super().  An NFS client that keeps the handle
across a server remount triggers it through nfsd.

Patch 2: ceph_mdsc_build_path() drops the empty snapdir component
when the walk ends at a disconnected snapdir, so the MDS looks the
snapshot name up in the head directory.  The decode of a
dir/.snap/<snap> handle then fails with ESTALE or, when the reply
carries a dentry trace, hits BUG_ON(ceph_snap(dir) != dvino.snap) in
ceph_fill_trace() from the reply worker.

Both were found while testing "ceph: do not copy unset bytes into
snapshot file handles" and are independent of it.  Tested on a KASAN
build of the testing branch with a vstart cluster: each failure was
reproduced before and is gone after, with fanotify, NFSv3/v4.2
re-export and open_by_handle_at() cases all clean at umount.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Xiubo Li (2):
      ceph: return the existing snapdir alias from lookup and atomic_open
      ceph: keep the snapdir component when building a path from a disconnected snapdir

 fs/ceph/dir.c        | 10 +++++++++-
 fs/ceph/file.c       | 13 ++++++++++---
 fs/ceph/mds_client.c | 16 +++++++++++++++-
 3 files changed, 34 insertions(+), 5 deletions(-)
---
base-commit: 27102e1331bc102fb241ecd79091024b605a566d
change-id: 20261214-ceph-snapdir-reconnect-2b6ce8adef1e

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


