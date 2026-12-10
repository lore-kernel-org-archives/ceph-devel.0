Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887652;
	b=z6c956PuD9NLTJbiRb3U+10vL+dmBc21tLt8dHvd9sVgU76l8rTkIDS1LtdEdAxBYUxK
	 HUAOJ2CeFpy/pg7LgAQuOiRtwyle/y5fhDJT7E/8wlG0qO7M9KKUlZoz8ommQEKEYmgHg
	 T4W4q08gt0Tx0Ocd7MHXiy2MimfZN+iiLAg3vuYPH99A539ybRF0EgkoTkn8TKPZsH/DO
	 BSlqbsP4PP/5mybmuyg1aNjveVBl+mKMa5cM8uC4pCf06Y86j18/dWl9O99fgviiq9V6f
	 B4QAPLmwewNyj5ZeDgptaIQ7Je/p5QkiU4ue/Y0Tuiuvr8Fl5+7Wzpjk9rXMGPqC/xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887652;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OM7grtyAm1I12uAKKQ0hVhDJw9dOU5Af458HD012G4E=;
	b=OPZYM6bn6gdNN6BRuWQ7O2lqQnoVF0o2tmh1iR4em3b+LAXEPj6nZNFBt4ZWjNfs/moH
	 xcn4sTSjk1Vn9Xr6zD85EXvEFGuB1SB0G+bFDLIU2JA8QIeQSrdykDYElDm45vYMfksIe
	 N9j+TgWVkTD9LgGwJWQRhS4ndXWq9vWoI8VmubGToWM+QNPcyBfsikRh10Hjk/hudQaki
	 6lOL1wExHxGwgzA0M3liy7CypgJU2ed4S5FtTi+D2UFtoRQRbVS1Sy8oEyLVnfPjEzszf
	 J6EYTbpVTn7K84HekZ9gGfWwuBPYe7wlLWvbeZjhH6/hxXuVNucCar90DqjzrZ0pEjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsoUhX2+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6005606A31D;
	Thu, 10 Dec 2026 07:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsoUhX2+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796887651;
	b=2WQO+GIYvi81m/Z+1bJ5DsperGNh4eeZNMZwBMY/1YuMFl4OSZpugpbXSmx8w7n7qxSd
	 TY5Yb+wyEuqeGAr//oy17JwefNq0lBMa0wt434DWuW092Jzp+JeSlZEFYR2pcN35WNkc0
	 vaf+yoYN4OltCC97+MA3OSPxVPcqip+OpC/dqdJNZ/9LPempeevanOXQ1nHzloQz0dsJz
	 0IldRz69vRwpic3Bz8o+BqmLl2Es6QRNB+H8UEfkyceiUofmzFRGhd6PLSq1SKRnInMQO
	 1XaUDgB4laUg0ABy6aCds1fYSmU1/M79f9WPAnxT7nNrvRqLxp0ncjkb7mn4anB2Cag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796887651;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OM7grtyAm1I12uAKKQ0hVhDJw9dOU5Af458HD012G4E=;
	b=WxjZUAAkz8ApDmiiyVn462iR5IckHQxG+JkdWuS1v++l3/hjowGOrw9nDrpCAWoFC7sB
	 8NGhUt0oCzp5UN6bAweudGJPPjARiuDBhYQZpI7ZhZrSmHETcNQXS50KgHlyzihSBw1Ov
	 k5zRC8al+voPmEjJndOUoi0X66jMa8mfCxSeLQG8PtK9GEIwC/VjS1m6IloyBkcXzah4w
	 ma+csztpSNQLOXGgZeJhwahuzDFma2zZjqz793kZJ8EvVhCoWUaIQJRFmHepQwKre2LAQ
	 LZoNUwQIbO5iRwNnaaHwonLXWQP4o/hG5NNDkoceHGd7rSvu7M0CcKLs/xc0QA6SNvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3DCA61F00936;
	Thu, 10 Dec 2026 07:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887651;
	bh=OM7grtyAm1I12uAKKQ0hVhDJw9dOU5Af458HD012G4E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jsoUhX2+NENNFpEyCa/gEntNObYCg/xIugF1zg7Jj2pA6yVqf4Unyxyt1S35oWfCJ
	 Tge77xCQ/mDm1Y+33D7PvHYSbKfo2Ea4TdMptCnlCIBBmWR7t64ufYGqx89MU55Jja
	 D1A7r0AL8eKG9rEfwdw6o9SApLoQbKvkQAe1XhfJTwgmf2i1h17Ic2n7FZVb9OmlIB
	 u482cbaL4i0iMinDg4ybpX5xv8x8w8hUWxi7b7HIlu4c506uLrnvkyiSRDuFkdpmWp
	 CuxkDt56qsPBmhSS/IUoy0Ig+FUwnDrnyobV605z05SJsbiroiUuK1PvJTaNWuZSfS
	 hCKiu0iH/sZyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF0F251E4B;
	Thu, 10 Dec 2026 07:27:30 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 10 Dec 2026 08:27:26 +0100
Subject: [PATCH v3 1/3] ceph: stop writepages once nr_to_write is used up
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
Message-Id: <20261210-ceph-mmap-no-overwrite-v3-1-260336a2ba7d@clyso.com>
References: <20261210-ceph-mmap-no-overwrite-v3-0-260336a2ba7d@clyso.com>
In-Reply-To: <20261210-ceph-mmap-no-overwrite-v3-0-260336a2ba7d@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796887648; l=2014;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=86ydf6pKFgU5BD1mPwQRpo/xXbb/vNv8BA+ifYsB+vs=;
 b=Ds2HAzSdGdB7Pv4fOByUu87LmSGn3RmE92JS1HqdISSu6YC3dABGQ/xr35hj38UeNY/0KY1gA
 2m7ZwDVBpFgCNbJzIcBYRnPje7dWcZ4+1YWnOjLeKkVz7Q48NYmt7uV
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
index de3431f28ba9..7c367f79782b 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -1474,7 +1474,7 @@ int ceph_define_writeback_range(struct address_space *mapping,
 static inline
 bool has_writeback_done(struct ceph_writeback_ctl *ceph_wbc)
 {
-	return ceph_wbc->done && ceph_wbc->index > ceph_wbc->end;
+	return ceph_wbc->done || ceph_wbc->index > ceph_wbc->end;
 }
 
 static inline

-- 
2.53.0


