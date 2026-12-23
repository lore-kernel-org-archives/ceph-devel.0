Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798070365;
	b=z8ELZDfe8d4/awleCUIpDyQRUi6jV0kSadXkpYDzuLCe5+RGjOjkn7ieWTlj+whv3thg
	 xoT1/5yLKA7PpZysksapKBncVW3OtLMU5w08NyvANrX58usk2pPL0Q4fJuoTQp6dUGVpY
	 rnPg1n2oqhVr8u+CuLyKKNGz30FXJrMOXSvWLjgMVpkr40CzskNkDz/a+RT+++MW0O6Mh
	 HKemp/1dabDG4GfMTAi8nqPZVi1gTIPwEw1GbRi6SgQsfezqgE8jv4r9dDIoTq0ULBO2V
	 SNePk270FWXmn+yiq0FjIvM12/GLFbuhUPoCpKwijgpRMnAmOsVqRI3Iuw2KTcNxjwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To;
	bh=MkP5y6WIQQrdSkeUwvc+AQCEilnK+MU86eUkFTe2Lvk=;
	b=nh5ga9pboDmgmx1lo8nVA2PPbhyORePFRhWzda2gc45R67TJ5Tvcw2ZEk8sHzITAd0UQ
	 9xPyqBrYzWPUftmnf8iAyCFtPv7uxVov8GVDfkkPm1xwT94kGB4A/ksLr6L/tV7FDGMuK
	 6xR+pIDiWmVX4uP6yVn8Z2jKO0FM0q5ZEBrCEZMkg9FrPc+dUiD5xZCn7YtqWOtEV4oxm
	 C8bd0S7/LJ1STNv7Sj8/KDvKBkQe0EHGDAzQjuJrK3ICvcdxjpU0xJypOXw8lD24W5fZN
	 L3qudNqRv6TK4ibE5+EwfN63J978GWHG9IU6hIb42Ng2i3QQV00ZDUDWe5jTw75UoHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=BrQe2ach;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9BD606A333
	for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 23:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A9BD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=BrQe2ach
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso18318485e9.0
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 15:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798070362; x=1798675162; darn=vger.kernel.org;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MkP5y6WIQQrdSkeUwvc+AQCEilnK+MU86eUkFTe2Lvk=;
        b=BrQe2achEsOCxnPXSqEM3V9h+UnxyTJtlhCdiTfQOxGnZXw+caw9eLNzJVVR1sjcXY
         AqARp5aODMa3et2I4VbTGUweldDOWUNXUetxWA9U7QGCyik6axve39qK6/u3woDCrYAA
         PD5xPHcbQs2shHAz1QLLUT4iEwYxff4zH80qE1RIogS01/EaVkAyg/Xm0XiT8wBAhX6s
         vbd0KDgmeyfIkkwO4NNIfWZzVc53cKVfn3kDXQwFrL4LhBrzZ9mRtptGZfRWtU/ElQ+6
         039bVAmMZODVOP9WEmO68DzWYAIZ0YDoWuuxf4KCzN7Qe12lDe1XQ4QsWWUN0dffYBnA
         h+DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798070362; x=1798675162;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MkP5y6WIQQrdSkeUwvc+AQCEilnK+MU86eUkFTe2Lvk=;
        b=izHcd/PzXIKDlLxmbtK4EqjqMcLII+ilG0ecrCIXCJhlyd8X6B+17ECp2Mk3elsFme
         wMVeDAf0ctNIlrlhdxIZ4Nn64r7g3hWmg5wR7XctPgEodUmnFIRs9TbwFxFZCgpRdm2I
         1p1icjnP7NKnRhX1zigoHV3TblNztLKmlcD5BZZK5D3l8PWetfVXUwEe/4qyh7i9ep1i
         KhgTBGGpUYNXqcpccRe7ZEsylEzCEJvZlAKnjwKJ12umlnos+u3ShVVL6gnBxOpg2CVV
         JhqaIo0tHkOgOXe8WOS+7bk0PSx2Y9pegSVQXFndaokc96rGt24cQHNZLsxUjT0RdUK9
         7jUA==
X-Forwarded-Encrypted: i=1; AL+hErFKkvZC4LX8G+fvXa/Cy9m7i/ES+QMiUIvqAhLIEKGAxw61RJ7Hvk1hDmtk5zJ7yQkUeUMxF4DnYVhv@vger.kernel.org
X-Gm-Message-State: AB4q+uHUQYnL4t7MgSUEV3YC3P07BYcwXupgadsdBFoGOtOJYdEXlVtd
	+QCtYW7FxkCD2a4f5gFxZ+7POYGCZfjinUx0HpBvUV+lT6rFLM9P1iYkKoSYZbYIPHU=
X-Gm-Gg: AZFdTZd5Dx9SHHz4WQkXPRiFrnWVR9EpRuVrU/kPIvT8vgcueSh4+uPJ2/k1DnkbTaX
	hw880/5jyLGbNlwVqbvdWVsZG85QAgPRZdGKc6mSSkA/tQvGoO1DtZCYwggbifLOjljCU592A+t
	Qa+5PJSUaYP+q6ETZblQ4esqzvY99QfglYD6XP4KEVf3Xv2v0ltUt77iuF/xW18pfrvWUaddzog
	CEFGR+EtcepsvQgHZeYdxm+XvXXttBxEIJgU5IG8O/QtzFiTHdsAQZbkPrwbiFFbOoBYzIxh7S/
	dYDoaL2YVI0khf8/l3nZFjq5sMb/uuNJcJNv+2Vhvtx8RJBHcr/YiQmAmv7G7HZmofCx7CqcQiH
	JyG3qw/WVb96zTNtMaDgDL8hW+m+7y+MLZbSBd2pJ+M83fsZLBNfYiMXUtZhxMzWu83yhiY2uNF
	Z9U+1YTo1X3haYQPzQ9fDecE5umQuRMEvopLmW/6SmkYFpFG0HtOjn9S2y3e5WEvmi1/m0k/o8W
	ZwuWOZJBLf3JMIQ4UtIV1sGvdQYDeIaqwLqV9bOiwYN+iF9p2rGYmM44gv06ph8RCZfN49h0SVN
	nMbqD3QU3JIZj5fKYvJLVDDZ//ig6qi3Rlx/lKaKCeKuHlQqFqIpsVMH5gOtu5dVv8YOsOYj5dS
	qwdhX/yuNq8teHE+8EiCOLPNjuu189mj4rw4DXP+jV4QMVXX4+k046HfRN9o4/pJn65yEXHv7oA
	H3xjxVo38=
X-Received: by 2002:a05:600c:a316:b0:4bd:828c:22fc with SMTP id 5b1f17b1804b1-4bdcf85c5e6mr93586145e9.3.1798070362263;
        Wed, 23 Dec 2026 15:59:22 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm784023a91.9.2026.12.23.15.59.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 15:59:21 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------ex7gmW4aFchId3tAV8xFBXI7"
Message-ID: <ac91ce16-be9c-45a1-b190-3539ff71c9b9@clyso.com>
Date: Thu, 24 Dec 2026 00:59:16 +0100
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 12/30] libceph: follow pool migrations
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
 <20261222-libceph-ec-direct-reads-pool-migration-v3-12-a0d2eba46bc1@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261222-libceph-ec-direct-reads-pool-migration-v3-12-a0d2eba46bc1@uk.ibm.com>

This is a multi-part message in MIME format.
--------------ex7gmW4aFchId3tAV8xFBXI7
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Tue, Dec 22, 2026 at 04:08:13PM +0000, Alex Ainscow wrote:
 > +	checked_pool = t->target_oloc.pool;
 > +	if (force_resend && is_write)
 > +		t->ask_source = true;
 > +	if (calc_migration_target(osdc, t, &pi,
 > +				  force_resend || t->ask_source)) {

Hi Alex,

The watches are fine now, thanks: see my reply to the cover letter.

There are still two cases where a write that the source has applied, and
whose reply was lost, doesn't get ->ask_source and is applied again in
the target.  I tested both with debug code in libceph that drops the
reply of one DELETE, drops the osdmap messages while a pool is migrated,
and then lets the client fetch all the epochs in one message.  The
DELETE is a blkdiscard of a whole object of an rbd image; another client
writes the object again after the migration.

1) The primary of the PG goes down before the migration starts.

scan_requests() moves the request to need_resend in the epoch that
changes the primary.  It is not on any OSD then, so scan_requests()
doesn't see it in the later epochs of the message, and kick_requests()
calls calc_target() for the last epoch only, which isn't the force
resend epoch:

   primary marked down after e461, migration started in e467, last force
   resend epoch 474, 15 epochs in one message:
   send DELETE tid 46 pool 22 osd1 e460 attempt 0 ask_source 0
   (reply dropped)
   send DELETE tid 46 pool 23 osd4 e476 attempt 1 ask_source 0

Pool 22 is the source, 23 the target.  The object that the other client
wrote is gone.  Without the primary going down, the DELETE is sent to
the source with ask_source 1, and the object is still there.

2) The pool is migrated a second time, with the image mapped before the
first migration.

->base_oloc is the first pool of the chain then.  The monitors set the
force resend epoch of the source and the target of the new migration,
not that of the older stub, so force_resend is false here, and it only
becomes true after calc_migration_target(), for the target.  No OSD has
to go down for this one:

   24 .migrate-2   target 26  force resend epoch 497  (the mapped pool)
   25 .migrate-3   target 26  force resend epoch 515
   26 del                     force resend epoch 515

   send DELETE tid 70 pool 25 osd3 e498 attempt 0 ask_source 0
   (reply dropped)
   send DELETE tid 70 pool 26 osd1 e517 attempt 1 ask_source 0

The object is gone here too.  I got the same result in two runs of each
case.

For 1), comparing the epoch the request was last targeted in with the
pool's force resend epoch, instead of relying on seeing that epoch,
fixes it for me:

+	last_epoch = t->epoch;
  	t->epoch = osdc->osdmap->epoch;
...
-	if (force_resend && is_write)
+	/* also if that epoch went by since @t was last targeted */
+	if (is_write && (force_resend || (last_epoch &&
+	    last_epoch < pi->last_force_request_resend)))
  		t->ask_source = true;

2) still fails with that alone.  It needs the same check on the source
of the latest migration rather than on the base pool.  Once the
migration has finished, no stub but that source itself says which one it
was, and calc_migration_target() goes back to the root, so I also look
it up there: the pool with the same ->migration_target and the highest
force resend epoch.  With both changes the DELETE goes to the latest
source with ask_source 1 in both cases, and the other client's object
is still there.

I just attached my two patches to fix them and with them applying to 
this patch directly there is not data lose anymore. You can apply them 
directly or just use your better fixes of this.

Thanks,
Xiubo
--------------ex7gmW4aFchId3tAV8xFBXI7
Content-Type: text/x-patch; charset=UTF-8;
 name="ecdr-v3-fix1-missed-epoch.patch"
Content-Disposition: attachment; filename="ecdr-v3-fix1-missed-epoch.patch"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL25ldC9jZXBoL29zZF9jbGllbnQuYyBiL25ldC9jZXBoL29zZF9jbGll
bnQuYwppbmRleCBmYTgwN2YwLi40ZDk2NDg2IDEwMDY0NAotLS0gYS9uZXQvY2VwaC9vc2Rf
Y2xpZW50LmMKKysrIGIvbmV0L2NlcGgvb3NkX2NsaWVudC5jCkBAIC0xOTY2LDYgKzE5NjYs
NyBAQCBzdGF0aWMgZW51bSBjYWxjX3RhcmdldF9yZXN1bHQgY2FsY190YXJnZXQoc3RydWN0
IGNlcGhfb3NkX2NsaWVudCAqb3NkYywKIAlib29sIHNob3VsZF9iZV9wYXVzZWQ7CiAJYm9v
bCBpc19yZWFkID0gdC0+ZmxhZ3MgJiBDRVBIX09TRF9GTEFHX1JFQUQ7CiAJYm9vbCBpc193
cml0ZSA9IHQtPmZsYWdzICYgQ0VQSF9PU0RfRkxBR19XUklURTsKKwl1MzIgbGFzdF9lcG9j
aDsKIAlib29sIGZvcmNlX3Jlc2VuZCA9IGZhbHNlOwogCXM2NCBjaGVja2VkX3Bvb2w7CiAJ
Ym9vbCB1bnBhdXNlZCA9IGZhbHNlOwpAQCAtMTk3OCw2ICsxOTc5LDcgQEAgc3RhdGljIGVu
dW0gY2FsY190YXJnZXRfcmVzdWx0IGNhbGNfdGFyZ2V0KHN0cnVjdCBjZXBoX29zZF9jbGll
bnQgKm9zZGMsCiAJYm9vbCBlY19vcHRpbWl6YXRpb25zLCBwZ19taWdyYXRpbmcsIHBvb2xf
cGdzX21pZ3JhdGluZzsKIAllbnVtIGNhbGNfdGFyZ2V0X3Jlc3VsdCBjdF9yZXM7CiAKKwls
YXN0X2Vwb2NoID0gdC0+ZXBvY2g7CiAJdC0+ZXBvY2ggPSBvc2RjLT5vc2RtYXAtPmVwb2No
OwogCXBpID0gY2VwaF9wZ19wb29sX2J5X2lkKG9zZGMtPm9zZG1hcCwgdC0+YmFzZV9vbG9j
LnBvb2wpOwogCWlmICghcGkpIHsKQEAgLTIwMjAsNyArMjAyMiw5IEBAIHN0YXRpYyBlbnVt
IGNhbGNfdGFyZ2V0X3Jlc3VsdCBjYWxjX3RhcmdldChzdHJ1Y3QgY2VwaF9vc2RfY2xpZW50
ICpvc2RjLAogCQkJICAgICAgQ0VQSF9PU0RfRkxBR19MT0NBTElaRV9SRUFEUyk7CiAKIAlj
aGVja2VkX3Bvb2wgPSB0LT50YXJnZXRfb2xvYy5wb29sOwotCWlmIChmb3JjZV9yZXNlbmQg
JiYgaXNfd3JpdGUpCisJLyogYWxzbyBpZiB0aGF0IGVwb2NoIHdlbnQgYnkgc2luY2UgQHQg
d2FzIGxhc3QgdGFyZ2V0ZWQgKi8KKwlpZiAoaXNfd3JpdGUgJiYgKGZvcmNlX3Jlc2VuZCB8
fCAobGFzdF9lcG9jaCAmJgorCSAgICBsYXN0X2Vwb2NoIDwgcGktPmxhc3RfZm9yY2VfcmVx
dWVzdF9yZXNlbmQpKSkKIAkJdC0+YXNrX3NvdXJjZSA9IHRydWU7CiAJaWYgKGNhbGNfbWln
cmF0aW9uX3RhcmdldChvc2RjLCB0LCAmcGksCiAJCQkJICBmb3JjZV9yZXNlbmQgfHwgdC0+
YXNrX3NvdXJjZSkpIHsK
--------------ex7gmW4aFchId3tAV8xFBXI7
Content-Type: text/x-patch; charset=UTF-8;
 name="ecdr-v3-fix2-chain-source.patch"
Content-Disposition: attachment; filename="ecdr-v3-fix2-chain-source.patch"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL25ldC9jZXBoL29zZF9jbGllbnQuYyBiL25ldC9jZXBoL29zZF9jbGll
bnQuYwppbmRleCA0ZDk2NDg2Li5jZDZmNzcxIDEwMDY0NAotLS0gYS9uZXQvY2VwaC9vc2Rf
Y2xpZW50LmMKKysrIGIvbmV0L2NlcGgvb3NkX2NsaWVudC5jCkBAIC0xODYyLDYgKzE4NjIs
MzggQEAgaW50IGNlcGhfb2JqZWN0X2xvY2F0b3JfdG9fY3VycmVudF9wZyhzdHJ1Y3QgY2Vw
aF9vc2RtYXAgKm1hcCwKIH0KIEVYUE9SVF9TWU1CT0woY2VwaF9vYmplY3RfbG9jYXRvcl90
b19jdXJyZW50X3BnKTsKIAorLyoKKyAqIFRoZSBzb3VyY2Ugb2YgdGhlIGxhdGVzdCBtaWdy
YXRpb24gdGhhdCBAcGkgdG9vayBwYXJ0IGluLiAgRXZlcnkgc3R1YiBvZgorICogYSBjaGFp
biBwb2ludHMgYXQgdGhlIGNoYWluJ3MgdGlwLCBhbmQgdGhlIG1vbml0b3JzIHNldCB0aGUg
Zm9yY2UgcmVzZW5kCisgKiBlcG9jaCBvZiB0aGUgbGF0ZXN0IHNvdXJjZSBvbmx5LgorICov
CitzdGF0aWMgc3RydWN0IGNlcGhfcGdfcG9vbF9pbmZvICoKK2xhdGVzdF9taWdyYXRpb25f
c291cmNlKHN0cnVjdCBjZXBoX29zZG1hcCAqbWFwLCBzdHJ1Y3QgY2VwaF9wZ19wb29sX2lu
Zm8gKnBpKQoreworCXN0cnVjdCBjZXBoX3BnX3Bvb2xfaW5mbyAqdHBpLCAqc3JjID0gTlVM
TDsKKwlzdHJ1Y3QgcmJfbm9kZSAqbjsKKworCWlmIChwaS0+bWlncmF0aW9uX3Jvb3QgPj0g
MCkKKwkJcGkgPSBjZXBoX3BnX3Bvb2xfYnlfaWQobWFwLCBwaS0+bWlncmF0aW9uX3Jvb3Qp
OworCWlmICghcGkgfHwgcGktPm1pZ3JhdGlvbl90YXJnZXQgPCAwKQorCQlyZXR1cm4gTlVM
TDsKKworCXRwaSA9IGNlcGhfcGdfcG9vbF9ieV9pZChtYXAsIHBpLT5taWdyYXRpb25fdGFy
Z2V0KTsKKwlpZiAodHBpICYmIHRwaS0+bWlncmF0aW9uX3NyYyA+PSAwKQorCQlyZXR1cm4g
Y2VwaF9wZ19wb29sX2J5X2lkKG1hcCwgdHBpLT5taWdyYXRpb25fc3JjKTsKKworCWZvciAo
biA9IHJiX2ZpcnN0KCZtYXAtPnBnX3Bvb2xzKTsgbjsgbiA9IHJiX25leHQobikpIHsKKwkJ
c3RydWN0IGNlcGhfcGdfcG9vbF9pbmZvICpwID0KKwkJCXJiX2VudHJ5KG4sIHN0cnVjdCBj
ZXBoX3BnX3Bvb2xfaW5mbywgbm9kZSk7CisKKwkJaWYgKHAtPm1pZ3JhdGlvbl90YXJnZXQg
PT0gcGktPm1pZ3JhdGlvbl90YXJnZXQgJiYKKwkJICAgICghc3JjIHx8IHAtPmxhc3RfZm9y
Y2VfcmVxdWVzdF9yZXNlbmQgPgorCQkJICAgICBzcmMtPmxhc3RfZm9yY2VfcmVxdWVzdF9y
ZXNlbmQpKQorCQkJc3JjID0gcDsKKwl9CisJcmV0dXJuIHNyYzsKK30KKwogLyoKICAqIFdo
aWxlIGl0cyBwb29sIHRha2VzIHBhcnQgaW4gYSBwb29sIG1pZ3JhdGlvbiwgc2VuZCBAdCB0
byB0aGUgcG9vbAogICogdGhhdCBob2xkcyB0aGUgb2JqZWN0LCBhcyBPYmplY3RlciBkb2Vz
LiAgVGhlIHRpcCBvZiBhIG1pZ3JhdGlvbiBjaGFpbgpAQCAtMTkwOCw2ICsxOTQwLDExIEBA
IHN0YXRpYyBpbnQgY2FsY19taWdyYXRpb25fdGFyZ2V0KHN0cnVjdCBjZXBoX29zZF9jbGll
bnQgKm9zZGMsCiAJCW1pZ3JhdGVkID0gdHJ1ZTsJLyogZmFpbGluZyBhbGwgb3BzICovCiAJ
fSBlbHNlIGlmICh0cGktPm1pZ3JhdGlvbl9zcmMgPCAwKSB7CiAJCW1pZ3JhdGVkID0gIWZv
cmNlX3Jlc2VuZDsJLyogZmluaXNoZWQgKi8KKwkJaWYgKCFtaWdyYXRlZCkgeworCQkJcGkg
PSBsYXRlc3RfbWlncmF0aW9uX3NvdXJjZShtYXAsIHBpKTsKKwkJCWlmICghcGkpCisJCQkJ
cmV0dXJuIC1FTk9FTlQ7CisJCX0KIAl9IGVsc2UgewogCQlpZiAodHBpLT5taWdyYXRpb25f
c3JjICE9IHBpLT5pZCkgewogCQkJLyogY2FzY2FkZWQgbWlncmF0aW9uOiBzdGFydCBmcm9t
IHRoZSBsYXRlc3Qgc291cmNlICovCkBAIC0yMDIzLDggKzIwNjAsMTQgQEAgc3RhdGljIGVu
dW0gY2FsY190YXJnZXRfcmVzdWx0IGNhbGNfdGFyZ2V0KHN0cnVjdCBjZXBoX29zZF9jbGll
bnQgKm9zZGMsCiAKIAljaGVja2VkX3Bvb2wgPSB0LT50YXJnZXRfb2xvYy5wb29sOwogCS8q
IGFsc28gaWYgdGhhdCBlcG9jaCB3ZW50IGJ5IHNpbmNlIEB0IHdhcyBsYXN0IHRhcmdldGVk
ICovCi0JaWYgKGlzX3dyaXRlICYmIChmb3JjZV9yZXNlbmQgfHwgKGxhc3RfZXBvY2ggJiYK
LQkgICAgbGFzdF9lcG9jaCA8IHBpLT5sYXN0X2ZvcmNlX3JlcXVlc3RfcmVzZW5kKSkpCisJ
aWYgKGlzX3dyaXRlICYmIGxhc3RfZXBvY2gpIHsKKwkJc3RydWN0IGNlcGhfcGdfcG9vbF9p
bmZvICpzcmMgPQorCQkJbGF0ZXN0X21pZ3JhdGlvbl9zb3VyY2Uob3NkYy0+b3NkbWFwLCBw
aSk7CisKKwkJaWYgKHNyYyAmJiBsYXN0X2Vwb2NoIDwgc3JjLT5sYXN0X2ZvcmNlX3JlcXVl
c3RfcmVzZW5kKQorCQkJdC0+YXNrX3NvdXJjZSA9IHRydWU7CisJfQorCWlmIChpc193cml0
ZSAmJiBmb3JjZV9yZXNlbmQpCiAJCXQtPmFza19zb3VyY2UgPSB0cnVlOwogCWlmIChjYWxj
X21pZ3JhdGlvbl90YXJnZXQob3NkYywgdCwgJnBpLAogCQkJCSAgZm9yY2VfcmVzZW5kIHx8
IHQtPmFza19zb3VyY2UpKSB7Cg==

--------------ex7gmW4aFchId3tAV8xFBXI7--
