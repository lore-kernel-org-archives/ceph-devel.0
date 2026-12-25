Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798199745;
	b=eC/+7lye4WFC/UxUgv6xHyhufbju23sa7iyatEiUoRdFfIOYQqDq2v57zlnajpfx9PSl
	 jodL3Q+aSKlG1sYEN8YP1MLnn1lpD1Mdmds7GgmBd+aGXiR8QNsWFc9UugvgLvEsDxfxJ
	 AvSFGq2cjoseCqf1dT+vsNDMjbdkYCQ+Sx27zELJRY1rBdyKleTwfYhLHEty/GWj5dT4d
	 cavgvM5phJU35FLG5GNCFXG9ZB98D8KEagjLm3IpKthB4lLUVpca8YHmIYMpccllPoPVW
	 Py/9GR7121xLsNaxvxWhbQtHTcOe03J2mQQc8WjNh6XmFJCrY9iFgVnKY7KER3aPsSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199745;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s1qGV66WR7rcBUOArm0Nd8QqGXpWNrHqdNZdvepFuIo=;
	b=PTXjEgDbRUk9doiSFrgkodED2x4tQu4LOtqwg8GOMAQvdT/lJZJzgNfIXiGyjizW2vGx
	 5IxjqcsYdhpOW1lTLrroaUdOv3rlvoJhsLK1CJEV0y+HkBY/HzplDD9zmDNfS5HOC0LaI
	 oQFoFUf/IOeLK+xxOevO/9N4m9aQ86KFtq4DqcSmPRDOuWSe3HLV1MZyi7MBRup3Fogf/
	 dWZ4N6IlCycSQY8jm7JW8I6m8bo7DTLIhJ+tGr4xdlUjO0LaMuw5viz+CIh6Lhzajj6m/
	 u5Lvbtf8p8RTlVLTYM182uHVxhe2s+fYi6E3eBD+HQ7/hL/Z6bnMu8jaLbZEXbYLKWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYiCQoYI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 379AA60A260B;
	Fri, 25 Dec 2026 11:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYiCQoYI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798199745;
	b=nFRYOBNKXDPywyoFdOx0IBFNkb/vc3QOO1aLwqu0F0HEWxxYa2Hj6NCmzLOcAlewIRSx
	 sQMGs4yh2SprjgT1UovGH3n7Yt0P0dR86Yo4IGPg+6oyatq4B0Sar6lPtK0jh9dS7cflT
	 hJOCAsAYoddP2IJXbnoDk1/anupl81f4PP+GfuN6FMuCbOgTo5YBbRtVbKZLxLZ+1V+Op
	 SpRbg0blwupwP7SOXRqoGLdZAR6Ww9xRp40EeMSHqCOCgwZc2KVLng6qJ5P0aw72ly974
	 qnwXgEPV1mjNbLrHz+aMn3tBQBV/j4iTQIBQELNssnmypSsPItaUzDNQZGPkEKJQHDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798199745;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s1qGV66WR7rcBUOArm0Nd8QqGXpWNrHqdNZdvepFuIo=;
	b=jax8zFeiECH33CK7BYoLLSgXNGNwQuPVDKM/wCJ6R+kSo9oEcoyiUkgrhqWqYi6KTFO9
	 v4F7YAlV0EJhK2OS/qKl7pCPAZ20VagzupaJMFuoh/R6LaxM5YT5NymgqVs/w6oe7KkHm
	 aBzibymDZBz7cV7568x4zdNS1CmGael5hX8Gqe2RAOMhDFrU3HyrgKGBBP3nr/fK8pipS
	 z64LkVgmKodLbSX6dT8OW3+FPBqKohjLitwM1A/ue4T0cj67x0afmr8jbquqeMBhKEJFD
	 GSl8HTj134KQYwmYZMfH6uHFE4nIYpzvhXO2x6/P0ExTVhpPalETGZBWBVoBGBIP4uA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D46441F00AEE;
	Fri, 25 Dec 2026 11:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798199744;
	bh=s1qGV66WR7rcBUOArm0Nd8QqGXpWNrHqdNZdvepFuIo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gYiCQoYIP9wEoE+mT1mKhBuU0+PRzrPiLZvAvqmatTltknYqhCt53cMSufg40YFaM
	 vlhLYyg36lOIM7son/6Mzx0fbHZ9sRip7DNTGUSwQh1FZTKfJvyICB5Zl7mIguY0xU
	 CE2BtyNtnvFjmSGDsGyl76dZkhgixHB8sXJZw/4AQSTVe40OM4nzmUc9mG4FWrvhhg
	 9dMIbINgkJ5d/B7U31Px5OmTXZzr8QCOt5fArziZB9dNlNyvtFgEO4ObS4WvHRRHnS
	 glDp4v4su+Kn9ONGQ4og49kIW7K1WxNyJt7OF3iGomeUazVMyi/E3Sk+kN48+1AFOR
	 Ks83xsV8be9/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 480235795E;
	Fri, 25 Dec 2026 11:55:43 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 25 Dec 2026 12:55:35 +0100
Subject: [PATCH 09/11] cachefiles: drop the old file if an invalidation
 fails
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
Message-Id: <20261225-cachefiles-state-v1-9-583240f65562@clyso.com>
References: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
In-Reply-To: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
To: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
Cc: netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798199734; l=2683;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=DM6BYGe2fPzi1BsLIn4UnaDb6vpjNX5VVgh6VWKOfnM=;
 b=6OryS/dCq8gam7qjgKVHipxWq1rzmB19i6LVf7RP2KhMdoW1r0MBPWKWtSkzytgQLkG6/IXcn
 wUuT6SdcOXXAp9He7dDlVEilN0xkX6J7AJbcS6YIDXTpV/J63LHn1YY
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

cachefiles_invalidate_cookie() replaces the backing file with a new one.
If that can't be created, for example because the cache has no space, the
object keeps the old file.  fscache doesn't use it any more, but when the
object is withdrawn, cachefiles_commit_object() still updates the xattr of
that file.  The cookie has the state of the new data by then, so the old
data becomes valid.

On ceph, this happens if the file is still open when cachefilesd is
restarted.  Without the restart, the version of the file has changed again
until the xattr is checked.

Mark such an object, and delete its file when it is withdrawn.

With the creation of the file made to fail, on a KASAN and lockdep kernel,
files with old data after another client wrote to them and cachefilesd was
restarted: 12 of 18 before, 0 of 18 with this series.

Fixes: 1f08c925e7a3 ("cachefiles: Implement backing file wrangling")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/cachefiles/interface.c | 5 ++++-
 fs/cachefiles/internal.h  | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/cachefiles/interface.c b/fs/cachefiles/interface.c
index 5e291f845d89..49429cc324d3 100644
--- a/fs/cachefiles/interface.c
+++ b/fs/cachefiles/interface.c
@@ -289,7 +289,8 @@ static void cachefiles_clean_up_object(struct cachefiles_object *object,
 {
 	struct file *file;
 
-	if (test_bit(FSCACHE_COOKIE_RETIRED, &object->cookie->flags)) {
+	if (test_bit(FSCACHE_COOKIE_RETIRED, &object->cookie->flags) ||
+	    test_bit(CACHEFILES_OBJECT_STALE, &object->flags)) {
 		if (!test_bit(CACHEFILES_OBJECT_USING_TMPFILE, &object->flags)) {
 			cachefiles_see_object(object, cachefiles_obj_see_clean_delete);
 			_debug("- inval object OBJ%x", object->debug_id);
@@ -409,6 +410,8 @@ static bool cachefiles_invalidate_cookie(struct fscache_cookie *cookie)
 	return true;
 
 failed:
+	/* Don't commit the old file with the state of the new data. */
+	set_bit(CACHEFILES_OBJECT_STALE, &object->flags);
 	_leave(" = f");
 	return false;
 }
diff --git a/fs/cachefiles/internal.h b/fs/cachefiles/internal.h
index 3ad20b26f022..de94595b0a09 100644
--- a/fs/cachefiles/internal.h
+++ b/fs/cachefiles/internal.h
@@ -52,6 +52,7 @@ struct cachefiles_object {
 	unsigned long			flags;
 #define CACHEFILES_OBJECT_USING_TMPFILE	0		/* Have an unlinked tmpfile */
 #define CACHEFILES_OBJECT_UNCOLLECTED	1		/* Written by fscache_write_to_cache() */
+#define CACHEFILES_OBJECT_STALE		2		/* Failed to invalidate */
 	uoff_t				object_size;	/* Size of the object stored
 							 * (independent of cookie->object_size for
 							 * coherency reasons)

-- 
2.53.0


