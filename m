Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797467887;
	b=nBB1MpVwa9zJzj4OnWkGFOh5tgGnl5s8r9j7RxbQjxRK+iIDG+cPl1La3UMb7+iBqRbc
	 s+2yCXYUPAPS/WNcGLHjBB9HlTpeHtzNOv0nbP3C/yq3ocpRUHbWyxf3zc9oeIDRzNW0a
	 xvPP+0JoQkRmwN/FkEUmRTfdjKwmUQ7huC7cgcJMiLfsdjpUilOGTUkjl+oJPvjUAlhp7
	 VoLmbBHTnnEskZ1W4rVxMMhBHsRp1AaJJ1HVIkNGtOkcvbRQGAQ2Re5EGUzQNxU+rPYY3
	 XcGdjzU6qC/zYupufF8B4vOoAtugoCzYpIs/olcXGZWIFbaO0nIGmYw92TlDXJpb2Yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467887;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ASLdzMsbQeVAZ6y1qCsG+YBshruKBe/U28o3KpRBMpw=;
	b=2+EhBQ9d7M7Yh4pLlKh/vs4kuoIYFnrvpUa+wBWO6TCEvxoFw5/BCMPzYGt1Otq7+j0t
	 Vj7vAUYWHSroUG0bbc6X1kl+ABjfMDo5bqvLGVipXNdF0lbjJ1Y0PMSwEpZ61G8Y0COg7
	 yOOPS0UPoV8EWnVseHueCMoFAMDeaVy6R0yogK2DS0gs9xIzUviX9uODDcEMoRgYUbt5/
	 Y3oh5GQEiWCd0D6Q+/mGdkj79ljEk20Roaz7d6nZ98AhcpuyQ9C0Ya+iRn9a/QMCWWVzR
	 WSrvL61z3Rsk7wvKgmJNxNWSBkDZD3rDVHwRe3CaMU0yK+TmO+17AOn9ab1FgvbK9SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6L+OovO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC096606A322;
	Thu, 17 Dec 2026 00:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6L+OovO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797467886;
	b=DqyP31XjH8ePrx7tRcvcH3aEXuWHclfpSRu0/HP1XOLhUo0KaoQs+irR3rY2fKU9aLDK
	 mL8lPKMwq8djzaBk1slv6F6knOdIICww6q17nAgGWNXbWMN119hGmjHiIE2iZ1Qu2BiVj
	 rhG9qMAw+JjD9dqb9qpRvoqE+kfufbJVbhT/DijDaqTnNrIXqGJDKHTMBWRk22i18Pvqu
	 7d1JeMIp4YG4pGwEutdh8xYC5cRtGybn4eR8ek8fjIEF/O2lQvzERPLhG3ocj8z1dcf6n
	 Xk++fcLYdFwNvk/i9oLHDFuHffD2UggQSEKWD5MblDLOHjanZfmMsqjVD9uzqD+SoIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797467886;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ASLdzMsbQeVAZ6y1qCsG+YBshruKBe/U28o3KpRBMpw=;
	b=fLwNDc3EElx2eW1YHX3NcqmhBIHdCD6K7V86+8yETZegxc8yHaFWg4tAP4wvP4i4MTUK
	 FJZgx0+liBHr85oxsc2kF8mPNHus391NLT+BuSx2s5EP0w4cipREoLwQF+aAniipt/6eI
	 1NXXQUmyhjJmTw3h6CpdduS5cFR7RzeYSGHYImj2rvIHW5JM3WZaiv7Oy8+Jtwf88YgSg
	 IdrvDuC9bm9085SRs6DTetk5tousv8BgVnC/19YblrQOeygwKjMr/v3u6SOtRZhWiWba3
	 wV+StQR1WKP1IRj7V3lNFaBvcHUTDUmW6D1DE7Uy3NlLfm0eviHsmMoqwNQV6VpCatQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4090C1F01564;
	Thu, 17 Dec 2026 00:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467886;
	bh=ASLdzMsbQeVAZ6y1qCsG+YBshruKBe/U28o3KpRBMpw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C6L+OovOyjzHuNhvgSA6apCp8m06329EmU/uHqdsZZ0hwvb7/H8I2tk4Ure2o70WO
	 haj5m1dyvdLglnOui2UNOjRgzYIdaV0qplBi+LGZrfIgawVXmC6ybp8f6NemAv/8/n
	 z6taDh7MkN/ZVeJHxa6evkzmDlQdYRVTC6BUKGArb0qXc+KDHGX3ZX1FYzPheLkE9N
	 FtkUnao9A+TipC9jrqqILs8i3+YEHJopF7xWovO2QnbLV/uMCTzd+8SvIflBBKD12W
	 lq2Cusp9wxuOtWLLtEnERTOOJHCA600LeCNc+YR4Mm21TEbwBTuOd0JlsyLHLdjwQY
	 SX+kxQtCUyl4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF1F8549B1;
	Thu, 17 Dec 2026 00:38:05 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 17 Dec 2026 01:37:58 +0100
Subject: [PATCH v4 1/3] ceph: stop writepages once nr_to_write is used up
 again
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
Message-Id: <20261217-ceph-mmap-no-overwrite-v4-1-a672de671598@clyso.com>
References: <20261217-ceph-mmap-no-overwrite-v4-0-a672de671598@clyso.com>
In-Reply-To: <20261217-ceph-mmap-no-overwrite-v4-0-a672de671598@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797467882; l=2014;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=aHQljvRtIhlwm7qNfo7BcxaSttfV3i0ljYiTBdCuDNM=;
 b=/V+8IJ0HEPhCvYH5493tH8YyFyYyBgVejhFhGUq81g5e1FcyzrNzMDTQBUT1Jv4XWEliwgqSc
 DLXCYcT16jwDepNpME5q/637S/jzU6c5HlArST3qO7k2O61fsX73Yd5
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

has_writeback_done() has returned "done && index > end" since writepages
was split into helpers, while the loop it replaced ran on "!done &&
index <= end".  So setting ->done when wbc->nr_to_write is used up no
longer stops a WB_SYNC_NONE writeback: it goes on to the end of the
range, whatever chunk the flusher asked for, and holds up the
writeback of the other inodes of the bdi meanwhile.

Stop when either holds, as before.

Seen with the next patches of this series, whose writeback of folios
stored to through a mapping in MIX is per object: B dirties one byte in
each page of a 64 MiB file through a mapping while C has it open for
writing, and the flusher writes it back (KASAN + lockdep kernel,
writeback_single_inode trace events):

  |                  | Calls | Asked/call | Written/call |
  |------------------|-------|------------|--------------|
  | Without this fix |     1 |      13312 |        16384 |
  | With it          |    16 |       1024 |   about 1054 |

(Calls of ->writepages; pages asked for in wbc->nr_to_write and written
per call.  The chunk asked for is the flusher's, from its bandwidth
estimate.)

Plain writeback sends up to wsize per request and stops after such a
request anyway, so there one call wrote about 25K pages with or without
the fix, for a 256 MiB file and 13312 pages asked.

Fixes: ce80b76dd327 ("ceph: introduce ceph_process_folio_batch() method")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/addr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 66aeb41d0a73..4f9cc784a88d 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -1508,7 +1508,7 @@ int ceph_define_writeback_range(struct address_space *mapping,
 static inline
 bool has_writeback_done(struct ceph_writeback_ctl *ceph_wbc)
 {
-	return ceph_wbc->done && ceph_wbc->index > ceph_wbc->end;
+	return ceph_wbc->done || ceph_wbc->index > ceph_wbc->end;
 }
 
 static inline

-- 
2.53.0


