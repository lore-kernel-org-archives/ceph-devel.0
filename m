Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797485336;
	b=p8XWsmKgbiHp2hT5v+e55ct3fA0azEhyEHB1OYbYYpklDRU2zzshDynHgoS7vq9Cq+v5
	 lfht0xa8mwny1Y52NxDW0pNBeMvXh3GaxJj+B7ov1tsM3Tjl3kq+LL7wemHs3UryKKjr8
	 dORBpEaI7P40aL+XaXZQebyr4hWWUkmT3sO99gbyAoefhvde9Pr+vR336Bt/EIZhbOWtz
	 qStC902ueCVZ/2TgKZjb6VwmhmWdjR7xgxg5gcK/77dwDaFZuyR9MN9b/WmDep99b9Vkn
	 y8jVFV1tb5jfWMd1vZXGji9SDynRzvOlzZN27uOufK+QC+mTqFIfDdwHNdi4iLWwzig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485336;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ehK+Eyww9eQ9UGHqRjWzwSViVfvjFUmbY64j3tabVt8=;
	b=d7f3pFX4tixS97dKyQqmJIK4YNKWTEmkfrVbg8Y/YeVtdeP3nZiW4m7/RhNNYAaEmVQB
	 4gg2octKKkt+V965vmCohcphueCotPz1KefLv7cyL1vbDDXqvRVxXckDyz2Hs4x43Wpiy
	 lo0I/h/7hpl1IZX/aKg5HehBOA/uRuG2dy7HVQceQhABnrnTdhnOJNMCiTLAJugF5eHm6
	 1xqlu/cc+wAJzyq576oerUCIyzcgsHZ+npjs9U+ktSLOF7a0gYVbB8yxsVXUmzFXGEIYs
	 LsOJqLJUKxgc+4YrorxTPYcrHPCCzv0q2xM6MVeV6dwxDzALwK/0ffIy08M3ggB+HqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIIxfDAm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77AD4606A336;
	Thu, 17 Dec 2026 05:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIIxfDAm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797485336;
	b=SN6luvpfUsXyzQV/rOgaLF2C2iDt/V3/Ij5kH0v5Fw6/Z01wgrVD/AR87e/lZTFuvdU3
	 PzrWiqM7lUSXIwvTgHKqkG/aGPl2bu862D9+WewEcXOqqSPiNmlQgOMMDf7oHnvvaeOY8
	 FAqz3oJ/5VDIo/oSQFvfFxqJoWWw0mwqisKJRkg4EUxHt//qCz4ZmKRKjUsfGSiGDlNHP
	 y0CYB3+nK9P+GXPg5H5syz+4Smo8Z7kSSGhOmEujEeMPJYcf5SmL+JPT9HoBQxnf/i+mj
	 9Uv2VgHF8HBAa4Go0WW9GszG4xLnUMrJqbYyx82lmjnuChbyJjf+b5N4xiJu7/TBaeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797485336;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ehK+Eyww9eQ9UGHqRjWzwSViVfvjFUmbY64j3tabVt8=;
	b=LQikSIvK5oRTTOxbAl6TXO1p5gASoWlKr7jDbxqH+SEnD3ALrH6QvSQUZ2MYB2YOJf/A
	 Lp61QnQogT1KiINJHciC99z1GOjZDh+2zEu08HEhQWtEWd2MQpfEe6dbMf5TAY2mbXKa7
	 XKqQjqjGU0gyxAaDnrNJ8hinqudDvWz22Pctmjl32A48ImVCKGIn6GhjvS3WHDxHHayXC
	 rYBTP43JU2OmWJvpkxV9UFd+QlvtirC2DNdZ0fUrq/eCGyc8BAGdrxAK4zlJx/zI2wX+B
	 TuEOyUIfnm+/75d1RjMWXqypQsT/7jJBNgqomvHpvrqHxdqTLljCPEwZxepV04H7YEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 234FB1F00936;
	Thu, 17 Dec 2026 05:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797485336;
	bh=ehK+Eyww9eQ9UGHqRjWzwSViVfvjFUmbY64j3tabVt8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SIIxfDAmjhyiVoaCiM/KqIpbBM1q+/HDweRv4XoNTbNzVo2KSvktLYoSuzmQiubcx
	 bpi06q8tQDM7NsWsPrbNsZnr/01KUki9ECUP3hDfak2H0CqCGVorZyhcurQ2hxEFgQ
	 u2XOqu+LBtTzqWawGaTO+jMFi1zmytJxFd5UYu99GhWZ6wedLpVbnxe1oraEPH99O0
	 adqYZ1A4kPGMZEK55EpWgkFu650iAk+fVyDV78RwbR2i1j/3e2meOGnTTo60o1BOCG
	 DZ+stvRk9U7Nj4Api2u5muoIqnWMAPWSAb8Wf4AvHpAEBW2GXDqaHomLx0+HKFJmIl
	 /AYAjzfdzBOIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7917B54A91;
	Thu, 17 Dec 2026 05:28:54 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH 0/3] libceph, ceph: don't trust what an OSD says about a
 read
Date: Thu, 17 Dec 2026 06:28:36 +0100
Message-Id: <20261217-ceph-osd-read-result-v1-0-7267069bd580@clyso.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAyF4atI1gY6Q63iVcTFNIk1pahMVATx7
 o528+BbvH8Hk6hiUGc7RFnVdBwSXJ4B9WH4CCong3/4l/OuRJKpx9EYo4RrbPnNWDJVTEVXFfy
 EdJ2idLrd2ab925b3V2i+WnAcJ5l9tTV4AAAA
X-Change-ID: 20261217-ceph-osd-read-result-7dc8dc5f85d4
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org, 
 OpenSec Intelligence <security@opensec.in>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797485332; l=2077;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=cSrOC53pzLnU0FTbWSf4/b79Wpi9MphP33iMcvXqtzs=;
 b=AfCxwkNNOdQl9gGAQK6UOC81/j1angljTCM+NesCuiVapYZIBge6pqYmSljTAwXR/3/PTksMA
 iI82O+0ctPGDjTiEIC1OX1WOQIk6TpHmGD8dZjuraTNjGlDQJuAVftO
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

A broken or malicious OSD, or anyone on the path when auth is none,
can make the CephFS client crash, hand stale kernel memory to an
unprivileged reader, or return wrong data, through three things the
client takes from an OSD reply to a read without checking them:

 1. A sparse read reply without data leaves the extent map
    uninitialized, and the callers work out the bytes read from it.
 2. Error codes no OSD sends, such as kernel-internal codes or
    -EOLDSNAPC for a read, reach a BUG_ON in ceph_aio_complete_req()
    or in new_sync_read().
 3. The result of a READ is taken as the number of bytes read, beyond
    what the reply carried: an out-of-bounds copy in
    __ceph_sync_read(), a NULL dereference and a use-after-free in
    netfs, stale kernel memory returned by sync and buffered reads.

Patch 3 is for a report sent privately to security@kernel.org by
OpenSec Intelligence, who agreed to have it fixed in public.  The fix
they suggested compares the result with the requested length; that
still lets a result between the data the reply carried and the
requested length hand stale kernel memory to the reader, so patch 3
compares with op->outdata_len instead.  Patches 1 and 2 came out of
reviewing patch 3.

Each patch carries its test results.  They come from a KASAN kernel
against a vstart cluster, with test-only fault injection in libceph
that is not part of the series.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
Xiubo Li (3):
      libceph: fail a SPARSE_READ reply that carries no extent map
      libceph: don't pass on an OSD reply result that can't be right
      ceph: don't trust the result of an OSD read beyond the data it carried

 fs/ceph/addr.c        |  4 ++++
 fs/ceph/file.c        | 10 ++++++++++
 net/ceph/osd_client.c | 41 ++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 54 insertions(+), 1 deletion(-)
---
base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
change-id: 20261217-ceph-osd-read-result-7dc8dc5f85d4

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


