Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796725775;
	b=M1aYEyBXKNLLbM3f6mPrdKzyY6NjrbSA2DPo5d3yNGLJwxPRDp80Hi3C5j0vJaUdJORg
	 8QTvnpBVo0bVl4yaqeWuXvhqMu2+IP4HzG1H8JWAnIWRsV3kNwHC3G8fHtElGvmWhwmPL
	 wQ3wy1bWCxt7gJhXDp+lgYyNPApkH9s9OrfQlWMkCdy9CWyTScF2uXwWA40w3BqcoEqMa
	 Rx2+prwir5jOmKBbt/4Tjo3oWyAoZ1wGyTrlfpmd8esq1ccE3hhkEdeOpT9L09oDrggbj
	 /HIjcSqD/uOtUzoSDzzPcHI70NouCodj2kkaiaU5iUYRbjbbmfxiciia2EHV7U7RxJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MFQt+Y9XMyZZKHScsRUMnyf6pfZbvRt9CtJnT82v884=;
	b=FFdZYJyOS+Ruj5VM8SKsk3VKOob9WypbU8TmjA2S+9W4+CDIhkQVfupMslu8x+/PQTxd
	 3bR8d5sLb3s4qMPjoTyj+66HHANJ74ihohzAtFw2wo41yrBxKnFsSwiuJ47UED9ReSU1x
	 cJYmY0TiDujgn4UcKf4dCGYrYq0poyzCJ1/bdtDsV9I/+qMK6Z7cOJ6rMFsd0J5GV5lWg
	 ++xYHzK23lspt3ops5I7Jzz2Lt5d2mx+4aTaWDaniJLJA+zaUWhjP7upA0AmmZa43r2fF
	 7y843OS2qO1j4hXoKqjCMNWfkMrTw/b2kq+gUhtNEmTsSM8S4SFY+7X9cVHEbLx1g+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="qYc/65tk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2440B606A33A
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 10:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2440B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qYc/65tk
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c526cd606f0so489122566b.3
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 02:29:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796725773; cv=none;
        d=google.com; s=arc-20260327;
        b=ZKxn4lfZ8h1ul5QwFzCQvUcU4Dibz78OsKRw2IxEMGdk6YqLEtLprugoMeYn3vloN0
         SsuxiXcEqPH2FewOi4/a62bcpcePX9n/D/62O0HSzomp+XovonOI3XjGWLfVeiwaFnnN
         QmXf7d4XwyzA7RM6KgOLvQfxB7/Frm3QLr9fHovI1gQ7p0p0Fj1EnpVO9nzTCSld8+39
         JMfsc8tRIjTZeI92hykguDOvMeNsWCteWc4a7wDEqI53w9zM2YzZVK1YQVtXq2ej7DlM
         7FOF4vjy8q2Zc/VRIWvbT6tlCoBPZ79+ekV9ow7vza565tH+iRIZRLbc5iSI/nlbeII9
         FWfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MFQt+Y9XMyZZKHScsRUMnyf6pfZbvRt9CtJnT82v884=;
        fh=Z4gQelz+xvzGsMljDiz0rUxsiKCs7Ij/2wImggiHyxk=;
        b=g5Cq3dasmM9GHqmrGd9qDhAPyM/xEsUzp8w5p395eSnr1/seFcyD869zDzWjavuyVT
         gPBDy6uw3KpK/+zICeTK5fhNSmcYs7Y9sgbrtQzwodJ0ldQ/uSW4JtGFBwheh9masLFy
         /bzYMG5+wvyYFsYlVRKQ8T9NSzCADlyxAPDQNlfKKRCarEOj68oVXNeZZfTjMT3TdulM
         5ZB/fyYIa4pY5lIWV6btV1HXoapKdLB1AZ3KSjuZADctZGaeuD8BdQvN7Lv+FpmUEhhD
         ZdG98dvnFRKTEvKXghO7TStu5BCM5ju/FePjMlnY6cg+UP52Su/4ByX6dXkvRk7Lj+nN
         FifA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796725773; x=1797330573; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MFQt+Y9XMyZZKHScsRUMnyf6pfZbvRt9CtJnT82v884=;
        b=qYc/65tky9KGbJOhF83OrsYPAi8b4Ry/GkDeTWBNsVvoCi0UIWpEUBNPTF17GpGory
         e8FVCtPEHvA9/1dVhDDFdfX/rnrWlvzlhsNiKgXdlGA0s18yn6cByNSNAvjI5IyHqPYh
         Jo/1MOOwuoIeiI4TwUlzpJ/EDJZhtxbns4TZq6mWwnRX39b6Cr88EurMJKS03tYVnpQT
         npkpuHsqFZC65ptPUult+drKSHqylPrRTj1RJpPCyO3df5QfqZC9WzdBZjOXHmbAdPcP
         JNfzGZoPb0Ird4w8u3P51MTAt/LC9aQ4+k6WYbSeU+l6vexV/Bq5Ecdo8hvdTU6pTxVk
         pcJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725773; x=1797330573;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MFQt+Y9XMyZZKHScsRUMnyf6pfZbvRt9CtJnT82v884=;
        b=sbLJITxtOr4nTr21qVO18AHxwt/oVmPYMNeAKRszbMmJ9KuZw3OYuUj7R0VxNN6APt
         EbbusjjCfh1UnZ2x0luBfEknaEhKGN/wWR+pT1L+k1tdWqje02vDyvF6kdrbdiyGo1Dt
         6stjX2fQLexzcFzqyG7P7yzWWBsT0jTjFMMJRmYG4Wx3ai+udhuxy2tF8XHNyxsKLtKr
         /PYQ1hoDDE/Qxejli3N6CgAWqezWicA+r8gg81JtvjfiD4k2fjkg88RmwnQftWOHHmmK
         BiBfcZRUpjpbrglmvjnWgbeOWNAHRTX5S4usE5ok50zmYK8tPVU3OdOIxxMPIBvJZDFA
         m+xg==
X-Forwarded-Encrypted: i=1; AL+hErHajd4IorvGkYh0MBJrN11exxjkcZam/whSnGi2HhiY02jYHr33S7W3U3v1XBtmoUEzjqXYbdGnjsb8@vger.kernel.org
X-Gm-Message-State: APuU4Z9WkcWFooQDILmY2MHiCZ73rPS1CPrT1Ui9PNE/pUjTGEBeqzvx
	gfbAL1YDgXq1kC1aZSSXIEW9kfeFbOSlUpDDa59ZM+2MuXLwU6s+vpyvUoyfAOwxweGjQGUZ4Jo
	19ly1vncJuPPZCfeNXdjuFxuJD4PirdEl4TidsoF1UQ==
X-Gm-Gg: AZFdTZdpwEOckYnkcVRU0h1sat+AkBOripSCg+rM5I4+/RDgQG1qJ1UTAcTkUR8sUJQ
	UNJ0n52hdvkUCBL6QvJA9xAD5/+CKwHWP2wGj2TGLnLe9kbLbFHRfjxTPgsr4s1sQ78ZCuJ4GRI
	5cUnEYFGzeYbafYQ70XF/C5Iz/SQ/BgyNzAzkGY+qBKRP2uta9Vmul9N7xWPdSMZNgs+LS/qNFI
	q+WToM21y701D5HJ67OaMA/Dp5fbjY+zGO+Z4FkjZXY1rBV5H7GI4ItRE7xdjU9+DrZguJJ1Eev
	d1LfnOi3ZGpHHKfskHkBzGiFR9u7lRHOxYYuXmQ9XDScF0UPN/8/zFjxqI6mATOvGtun3ezpt2Q
	6PpV/TyIBv7t3NpS36bOfae2FOmbzNeVh1Y/QFkR7TW+e1+cTqcfn2X1hOLD/2WW1GFGbOZUQjj
	AEvwSCkP2IyQJRjtsjVnmaEz/SKis=
X-Received: by 2002:a17:907:7b98:b0:c55:8d4b:3745 with SMTP id
 a640c23a62f3a-c558d4b3a82mr22731766b.23.1796725773411; Tue, 08 Dec 2026
 02:29:33 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204082344.3384434-1-zhuyiming@kuaishou.com> <20261206205626.1574955-1-zong.carry@gmail.com>
In-Reply-To: <20261206205626.1574955-1-zong.carry@gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 8 Dec 2026 11:29:21 +0100
X-Gm-Features: Aa3M54pC41GN5tn-6E6rIQcoWOtVI4te6ThJnTbMBC5RsV6i--f70KvIHOSSoQA
Message-ID: <CAOJNxR+b8zus1nmoUvB_h6mUwyGcQSa_8ZWmgYf5LGTd3FhDeQ@mail.gmail.com>
Subject: Re: [PATCH] libceph: check ac->ops before dereferencing in __ceph_auth_get_authorizer()
To: Zong Cao <zong.carry@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Yiming Zhu <zhuyiming@kuaishou.com>, ceph-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 6, 2026, Zong Cao <zong.carry@gmail.com> wrote:
> If monitor authentication fails or tears down ac->ops during negotiation,
> ac->ops can become NULL while an OSD or MDS connection still attempts to
> retrieve an authorizer via __ceph_auth_get_authorizer().

Hi Zong,

Thanks for the patch.  I reproduced the crash and tested the patch, and
it fixes the __ceph_auth_get_authorizer() oops, but it is not enough to
fix the bug: the same mon reply still crashes the client a few seconds
later in ceph_build_auth().

How ac->ops becomes NULL: after a mon session reset, ceph_auth_reset()
sets ac->negotiating again.  If the AUTH_REPLY to the new hello carries a
protocol other than the current one, ceph_handle_auth_reply() destroys
the cephx handler and sets ac->ops = NULL before calling init_protocol().
If init_protocol() then fails (an unknown protocol number), ac->ops stays
NULL while the OSD/MDS sessions are still live.  It would be good to say
this in the changelog instead of "fails or tears down ac->ops".

Reproducer(KASAN, CephFS mounted with ms_mode=legacy against a vstart cluster):

  1. mount, write a file;
  2. nft DNAT the mon v1 port to a fake msgr1 mon, ss -K the mon socket;
  3. the fake mon answers the client's MSG_AUTH hello with an
     AUTH_REPLY of protocol 99, result 0:
       libceph: bad auth protocol 99
       libceph: auth protocol '???' init failed: -22
  4. ss -K the MDS socket so the MDS connection reconnects.

Without the patch this gives exactly your trace:

  Oops: general protection fault, probably for non-canonical address
0xdffffc0000000005
  KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
  Workqueue: ceph-msgr ceph_con_workfn [libceph]
  RIP: 0010:__ceph_auth_get_authorizer+0x28b/0x370 [libceph]
   mds_get_authorizer+0xd3/0x1a0 [ceph]
   prepare_write_connect+0x484/0x920 [libceph]
   ceph_con_v1_try_read+0xe3b/0x12d0 [libceph]

With the patch the MDS connection just fails with -EINVAL ("socket error
on read" in a loop), but ~10 seconds later the mon client's delayed_work
calls __validate_auth() -> ceph_build_auth(), which also dereferences
ac->ops without a check:

  Oops: general protection fault, probably for non-canonical address
0xdffffc0000000001
  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  Workqueue: events delayed_work [libceph]
  RIP: 0010:ceph_build_auth+0x68/0xd0 [libceph]
   delayed_work+0x57c/0x960 [libceph]

(followed by a slab-use-after-free in mutex_can_spin_on_owner() from the
MDS con worker, because the oopsed kworker died holding ac->mutex).

ceph_build_auth() lost its !ac->protocol check in commit 464691bd52b4
("libceph: ceph_build_auth() doesn't need ceph_auth_build_hello()"),
which assumed the protocol is always initialized; this path breaks that
assumption.  ceph_auth_handle_bad_authorizer() has the same unchecked
ac->ops->invalidate_authorizer dereference.  So at least:

-       if (ac->ops->should_authenticate(ac))
+       if (ac->ops && ac->ops->should_authenticate(ac))
...
-       if (ac->ops->invalidate_authorizer)
+       if (ac->ops && ac->ops->invalidate_authorizer)

With those two added on top of your patch, the same test runs for 25+
seconds with no oops.  But the mount never recovers: once the fake mon
is gone, the client reconnects to the real mon with its old global_id
and no ticket (the cephx state was destroyed), and the mon refuses it
for good:

  cephx server client.admin:  attempt to reclaim global_id 4145
without presenting ticket
  auth_reply(proto 2 -13 (13) Permission denied)

After that cephx is re-initialized without any tickets and every OSD
reconnect hits WARN_ON(!th->secret_id) in ceph_x_build_authorizer()
followed by "connect authorization failure"; I/O hangs.

So I think the real fix is to not tear down the current handler for a
protocol we can't set up: reject an unsupported protocol in
ceph_handle_auth_reply() before ac->ops->destroy(), e.g.

+               /* don't tear down the current handler for a bogus protocol */
+               if (!is_supported_protocol(protocol)) {
+                       pr_err("bad auth protocol %d\n", protocol);
+                       ret = -EINVAL;
+                       goto out;
+               }
                /* set up (new) protocol handler? */
                if (ac->protocol && ac->protocol != protocol) {
                        ac->ops->destroy(ac);

(is_supported_protocol() checks supported_protocols[]).  With that, the
same test gives "bad auth protocol 99", the MDS connection reconnects
right away using the existing tickets, the mon session comes back as
soon as the fake mon is gone (the mon logs "reclaim_ok" for the old
global_id), and writes + sync on the mount work; no KASAN or WARN.

The NULL checks in __ceph_auth_get_authorizer(), ceph_build_auth() and
ceph_auth_handle_bad_authorizer() are still worth keeping, since
init_protocol() can also fail with -ENOMEM after the old handler has
been destroyed.

Minor:
- -EINVAL is fine, but the con then retries in a tight backoff loop
  forever; that's acceptable as long as the mon side can recover, which
  it only does with the change above.
- Fixes: if ceph_build_auth() is fixed in the same patch, add
  Fixes: 464691bd52b4 ("libceph: ceph_build_auth() doesn't need
ceph_auth_build_hello()")

Thanks,
Xiubo
