Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798199743;
	b=RZR2067r/vUMjDDJ4k8gPsUhTM96bl66jIhHk8qdAU9vB2alBa4SqSJpvMJwBKz3N/3x
	 RgTl7hO6w3GRoPmCrPL18pFiq8hvFrlPwAaBlEegRXkDmMkBhGROBd7xqXgUVrCsSBv+h
	 bz3JssZX7UOKPQn3TDXroh0fmBDlfQMMcTtFoXKh++u5b6unWMjA/y25LPGR0OaJsMVhJ
	 IOuWZ2BCzZoJ2F9Fzy1Q4XSFoC+PZCGlWBtdggPXnEnETF5o+v727fED6brD94z72lHvA
	 nEfdlqcV5istaPFj917SDpVRhf0W6KALTuaXzn531ExYlbCLKQaLc2Dy6TJTWbCl93Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199743;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vtAdZ8sUHyDBPmM5FRGNOaYuxoqt5SPa/UfwQOJxe60=;
	b=ObgxBc25x/i3zt8+llMxgp2YyDJlb4BoU1rH0ejYSTKfaK4KJO5q0fPyaQQQOkHLOLn+
	 1ARxxJSX1PZof91vy9VE4mr78xzUxxQxjAjJv7GabNNxdgKchI9hKCxMrDPnxsnb94tZH
	 uNsOfIJ7tcUhfMZtNLe4zlOQpV0eebdBO5L1qsITuO2RD/wtPGRyPlRQYkVlQrEZuC4n6
	 aVLh4ceO5v1NpCvRZ0do85jorlSz5zvP+m9Hqtnuc1WURqW8FdALbb/EC5J4lcg9SZfbu
	 dMLTS4w9SAr+KFERo4eNX8PEMHYZk+F4Uplbg/eIIRz9lZOphzftC/eGXehStjUQzIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYzokaDz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FB7606A333;
	Fri, 25 Dec 2026 11:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYzokaDz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798199742;
	b=N9Sp1c9dU7tinnc0jmHZz0siXkGGdSFSF4XBezf4EtuOmScVj2LBbuov/ZDIH2nuMGpI
	 fjhtuwaLJ+5zqX+rhTJ+6eui1RGLpd3AYnszvC8a6goJsz25a9gbb2ZFKi8WIN9GsfCTe
	 dZgcGdEy4/o0zpwPZ4uNeHj4192eiv5F/bcX84iC3MK9n1uukXd4A3qtGwI97fXq3dIBN
	 BtWZRpTqfNVzt746spCb8RRV+oCpRVsvtCgwoftfYMs7B+OKLXbG847j9RGML7luv+Mtz
	 4xxtEaqaBes1XSZo9v6TTfIegH6YeyM2B50YqFjF9iSfy4GZHJWw9wwnz6GLRK5wWBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798199742;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vtAdZ8sUHyDBPmM5FRGNOaYuxoqt5SPa/UfwQOJxe60=;
	b=b452vNjz9UMyaeHAPSR0AA73EjMna4KBAWx7XWJCCEIX1ZktqPiMsN0cthw7+t9Iz36f
	 ta4tB+Oldeuioq0LUwQYZpKoOVZgUO/m+05DvyBzg07DLNYVgzoDJhGPLbC6WRlOPkJUP
	 BaQfcPVjmwXGw5ddoqwk/2nMR+Wdm+p1xkQgC/XesVcjOps6uRLVM6x11b92Kgv/Pt+C+
	 ke0na+W7Yb8lXx18Lc/eorVNcEzsh3TV0ZvFRst7oDr7iKM9+d5h1gzDt9p2p8QecE4CQ
	 QhGNJXSRjTj1TTNMD4bkWd4BYCV34fXZ7ax2OqwujswqR+vUMyV0OCg4rUMeaDI99Sg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC36B1F000DB;
	Fri, 25 Dec 2026 11:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798199742;
	bh=vtAdZ8sUHyDBPmM5FRGNOaYuxoqt5SPa/UfwQOJxe60=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FYzokaDzOnkUSN4jUrkJfZdXqufPkJg/OAGOiHjKn2/VzIIwnc5dhO1ZtDBhDZweO
	 6IVVypre1MrZNPztsWPpUVr6OTBHr5p0IvQdK8BfLRfD+Me59gKA8u0iiFcbzPUPOD
	 kP43sQOBBZ6dl1vpEiT5lJt7AwTTnVw/R5VgR46mhsUHNgdO/qgtpsxTAmYMRi8c1M
	 a7nLtupD5BqioSr65zw4EUMes6+J1dEVB/FVPxG0HYIsj2lMx3fn02w/tSAxxkMSpi
	 M4/40+WvRdxcyroOgRE84Y0gHvONorbYSl9NiY1gATlAjeiwFLzGbLOP61No1nxvA2
	 iryTmz3pTEeLA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 74C8D57946;
	Fri, 25 Dec 2026 11:55:41 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 25 Dec 2026 12:55:28 +0100
Subject: [PATCH 02/11] cachefiles: lower read_limit when the backing file
 is shortened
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
Message-Id: <20261225-cachefiles-state-v1-2-583240f65562@clyso.com>
References: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
In-Reply-To: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
To: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
Cc: netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798199734; l=1211;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=Gxr2Xom3J2t09NpQyP7+RC6IEToKJvU4MDZ17aLjS7g=;
 b=g1VaBAxOmwhpKjvwslGiNHkmB+HfzWZ8ajTjGC7EE5c2p0kegWpSlnlo+AQK9FVGfv1thzOhY
 jlqkgVaSFvLCq0543oqbdJu872zxecDrKMuy0HDsUkx6hGEf9batFCy
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

read_limit says up to where an object with CACHEFILES_CONTENT_ALL has
data.  It isn't lowered when the file is truncated.  When the file grows
again, the part that was cut off is still taken for cached, but reading it
from the backing file hits the EOF, and the read fails:

  - ceph mount with "fsc", read a file of 1M, drop the page cache
  - ftruncate() to 102405, write 200k there: ENODATA

Lower read_limit together with the size of the backing file.

Fixes: c990057233d1 ("cachefiles: Don't rely on backing fs storage map for most use cases")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/cachefiles/interface.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/cachefiles/interface.c b/fs/cachefiles/interface.c
index 0fbf305bd1dd..6013047001c2 100644
--- a/fs/cachefiles/interface.c
+++ b/fs/cachefiles/interface.c
@@ -198,6 +198,9 @@ static bool cachefiles_shorten_object(struct cachefiles_object *object,
 		}
 	}
 
+	/* What was cut off isn't cached any more, even if the file grows. */
+	if (atomic64_read(&object->read_limit) > dio_size)
+		atomic64_set(&object->read_limit, dio_size);
 	object->object_size = new_size;
 	return true;
 }

-- 
2.53.0


