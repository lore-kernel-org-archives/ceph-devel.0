Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796979906;
	b=owFXHkul1Tjmm4h/qApXqsVDwLlDWiQnr/dNaknwl8ZBmULz0tv++otxeuGmONROkSTn
	 QdcuilW8os0FIrTTkuT0TckShky1CfINC9nrljkvqQcoNU/kbCXUQ7CPtA79dyV05P88T
	 XzXR5HRopJk5WcObWsLkzHIwgOfSCeJYvnUhGWmUdGRjIcPdFlft7dav15rXLwmzsp78Z
	 5bxzYZ7kRtPBHDuvUNKNTaMibErT2pDH3hID64woL9WO+gBI2ldzQ0N3VyLZeXWT2YIK2
	 MfVEWTXhIjivsgZ3rcqZpM4UoX4NkBPhOxhWR2wv1BXnl/isOlidIGTMySI+noM6hmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uF1itCAYwKQEI9XABvb6Cjns8P8JkPSI/nLzykZiT9M=;
	b=JXU8NtqWv9wPz0cpsJ0nYPTYMdFqYRvgOL46a67VjJXDogWNGNkHQ1xsAmC4TWDaocyX
	 38lhGG7uiDDO0ejYVjDO+J0+6xODL/Q0TT4uZIO+oUIGXqDbNvb4rjHkwYj5obMUS3wQR
	 TgC32oKs9LF1dIBkKJWL4n1SteSc27HvwcP+ba8kcB4bjCBWzKvfqVlDQYmxHZJfD/UHY
	 XNQQqADrc6sjZESDnzZjwyhDfc+eAezyfiaP+J0QJHl/xDNWZbZ/hMIcefvgoE9GAHtVt
	 QWzclu/euNuIUu6gnd9HrDQBJi724pv0r1VcQvy4douqnN3Z4gh3FNHK5xQQfKXyDMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kxCcAgwP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86508606A684
	for <ceph-devel@vger.kernel.org>; Fri, 11 Dec 2026 09:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86508606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=kxCcAgwP
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so910563a12.2
        for <ceph-devel@vger.kernel.org>; Fri, 11 Dec 2026 01:05:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796979904; cv=none;
        d=google.com; s=arc-20260327;
        b=OFdt0G45rawWB+FocinqBV08Docaji4OCpNZjKet5BnGNQgRxqTfjIe+Ih53+dNg5f
         /DfgNz4k4WpFlLlKgZKTLPyeXUq3wqD3lSKhOUSlvD2JXW6kYLQkihPW/uYK0j1ahwSO
         uQx75ac/TWTXnN5DqpmTVtcOENzwr9D6LNRis20xH1rUKgamS8JsKX3mh03vYqiIAanF
         FbzLoy3SWlcwYn5P/RCaJSYPT62iaSRiuoHe/lVyP5bqliVc4TXBpaKqTSPd6djpEvZZ
         Wt2LvMhptLaJD9aLQgz1HFK5HL9RFagaqCKlz9BxoooefUE20JiRgogiO5DS/SItJRmF
         XNBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uF1itCAYwKQEI9XABvb6Cjns8P8JkPSI/nLzykZiT9M=;
        fh=NsMk9GvBMQGHpE/a9zDDi9JSfMsMXPbSaWWfzZpfPkA=;
        b=kCgTFtPnNlwqTcxQ4SsiJurc8BDLgws3nZz3/OxS4eCfpFw9HPLtsQgXv/CYFlESrr
         Ut8Z6cIZaldiQdY+CU5f192D+3FtjpGtp9qlLrLjdD6ATgbPq+Z9qk0lICxdjZEv4kAy
         eQbwfjBU8eXxujXToNhmmeF3EWdrrvuVv3uLGhjwbjCruPJg+ZWmOKo1qBuoztBlbiKf
         nhClZg6bn0tZfKzr307m2q/OnGO4G+TyWHyJ7foF+O/TTYrYQgwZurZE6iPtDiS1aqBR
         MSJ95rfKvNLPpZ422yB+zqgwOEV5X0/LgLci1bZV92ZjGn1TSUZ+8iLpT5mo6LqxZY/8
         zEtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796979904; x=1797584704; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uF1itCAYwKQEI9XABvb6Cjns8P8JkPSI/nLzykZiT9M=;
        b=kxCcAgwPRLSldjQdOnAyBre1fUugouahqX2LgKwqIDA2kFLJEA+JyFdCJXNwcKGmzX
         SYhEHXxopXKjemC9HYUM7zZZeVWHltNU7IguH+A+yOOX5L47BO0lnvbq3KGqOirUImv4
         VyXzZkYq0xhFIWdwEkabBbYyByiWIEA2S9tPG2rPZSdLtvBuCsR28IAyTMHrk8rFvLU4
         rryNbq1cz/PXpzFxb9gUj/hUGvEf/7Uonh2yLXRPuttG0dZ3MOBg9Al1wdcX8tSqrYBC
         e2+p2oMb6+raH+n9Es7F42AWtMZyHx/yB33VVfN4Nnwrof35GPwuQjwnGEXXELZeq/LG
         +AKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979904; x=1797584704;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uF1itCAYwKQEI9XABvb6Cjns8P8JkPSI/nLzykZiT9M=;
        b=gfJ5JQQHhhQDsg9fX/MlRZbWNEcJ2VcV9jazjpM0oHwZoXsVA9J5xgxGWwyWqg4gAD
         /jjX8Fw168f/+Gelxq7nSwGstIQY+RvUjhiOIqmfCZ89fh0BbVPCg8BUvigS0a8R/xzt
         EnuMgEcL62sixDESWrW6Mf0yJIgkI4zwTsMXx3+5b84OC57r4xh59Pyh3QhI1eW5uCfa
         RXtBiNXy7oG4DXCi0Vwpu9+NkAQ0ItmCTwIMlngl9wGb/CqTynoEYqqvwN6J66GwOJIr
         odEmCU6PohGRsBNcrqDQbCkWzK4gdbRIZOjCiutfHv4oow160Fs16u5bCnyMLOKk5ut7
         kvbA==
X-Forwarded-Encrypted: i=1; AL+hErHFQBfqyV6LreoA1JwQ126bOVqkejtArm4egFDYfAA2Z9QFRh7Uw/KCeylJ7EdnUkLOyTjmc3CcDP4g@vger.kernel.org
X-Gm-Message-State: AB4q+uG3VbWMvfBlLRKBwo771RR9hN57bCDqDNenc2DzHvicuNwSPrRM
	dr13uWN+HND8JTalhrKkRpR39DfSB16DIHHtx+ryyaC49pTHR9yQ0shRBBMME2nNuodG6WQ/BSn
	W6QhucaGY4SYLZQOVNgOVoTU9bkjy6FQ6hbZLj6dqgFxHr2hL7LgGzuLGYffxeHE=
X-Gm-Gg: AZFdTZdvbkXEhdDc7pGBsOzG+ccRtH0NDNXFxrkZUbeWtTTJDn74JFbrKonCP2LPgg3
	fFmPJf+APWf+bPVB7uu9ltn7HrvTrneSfQIQVoVRh0bz7TxyYMOkgZFziOL8CoqI4iWcJ1oPRUB
	zF9gsRSdMtupvMo0X7zZH9auCv9ZgHwlfXxsbDHCXSrF9DTD7iKgx57e9Qavzj97MO6AoXM9tpG
	mNI5G67Y5HyoJ8vAWcUGllHCUm0Nyx2zC1ztMWFd8Z9ADlRGGTohRLYMkA+/7qcikefP7cKD1Ll
	cjlc3roSKe0JZY3zcdqEF+8FgEPRGhmmO2cE/rkvZw+UBjFVuQTHTQnAbWz6bnmUXVzr+HypBCu
	xQkzReJEoMbJcULZcBW8i17CEa/PpMojDDrxbZQ7TTb0GvlvnYfhBpEpQRCpWNDnmzkOiWRuaOF
	MWvBDgwchoruzx13Th6ft98thxQrA=
X-Received: by 2002:a05:6402:1f4f:b0:6b8:8146:a115 with SMTP id
 4fb4d7f45d1cf-6c168f55625mr1199296a12.2.1796979903628; Fri, 11 Dec 2026
 01:05:03 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210134637.2780469-1-max.kellermann@ionos.com> <20261210134637.2780469-2-max.kellermann@ionos.com>
In-Reply-To: <20261210134637.2780469-2-max.kellermann@ionos.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 11 Dec 2026 10:04:52 +0100
X-Gm-Features: Aa3M54rs2_MKagKt0KM4OjxA7aZpn1fnJ06n9_zTG71kcp_JLdTCTD7LoGNVH4I
Message-ID: <CAOJNxRLfeyhTgjYXpM8xDhDupO5uFQ6P8AaFeJdLY+acQ35YnA@mail.gmail.com>
Subject: Re: [PATCH 2/2] ceph: look up split inodes before taking snap_rwsem
To: Max Kellermann <max.kellermann@ionos.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Max,

On Thu, Dec 10, 2026 at 02:46:37PM +0100, Max Kellermann wrote:
> ceph_handle_snap() looks up the inodes listed in a realm split while
> holding snap_rwsem for writing, and ceph_find_inode() waits for I_NEW
> to clear.  If a split from one MDS names an inode that a reply from
> another MDS is instantiating, both workers deadlock:

Reproduced, and the patch fixes it.  I held the I_NEW inode of a lookup
reply from mds1 for 15 s before mutex_lock(&session->s_mutex) and let a
SPLIT from mds0 name that inode:

  without the patch: ceph_handle_snap() sits in wait_on_new_inode()
    under snap_rwsem, handle_reply() of mds1 in down_write(), hung task
    reports, the mount is dead;
  with the patch: ceph_handle_snap() waits outside the lock, the inode
    is moved to the split realm once I_NEW clears, the snapshot has the
    right content.

One problem that the patch introduces:

The lookup is now done before the lock, so an inode of the split list
that is instantiated between its lookup and down_write() is skipped and
stays in its old realm.  The window is not only the few instructions
before down_write(): the loop sleeps in wait_on_new_inode() for every
I_NEW entry.  With split_inos = { Y, X }, X held I_NEW for 15 s by a
reply from mds1 and Y instantiated by a reply from mds2 during that
time (nothing delayed in ceph_handle_snap() itself):

  will move ... X ... to split realm
  (nothing for Y)

The unpatched kernel moves an inode that shows up in the same place
(tested with a delay before down_write(), as it deadlocks on X).

Looking up the NULL entries once more under the lock, without waiting
for I_NEW, closes it.  With the change below Y is moved in the test
above, an inode that is still I_NEW at that point is skipped without
waiting (no deadlock), and your deadlock test and regular snapshots
still pass:

                for (i = 0; i < num_split_inos; i++) {
                        struct inode *inode = inodes[i];
                        struct ceph_inode_info *ci;

-                       if (!inode)
-                               continue;
+                       if (!inode) {
+                               struct ceph_vino vino = {
+                                       .ino = le64_to_cpu(split_inos[i]),
+                                       .snap = CEPH_NOSNAP,
+                               };
+                               bool isnew = false;
+
+                               if (!ceph_vino_is_reserved(vino))
+                                       inode = ilookup5_nowait(sb,
+                                                       (unsigned long)vino.ino,
+                                                       ceph_ino_compare, &vino,
+                                                       &isnew);
+                               inodes[i] = inode;
+                               if (!inode || isnew)
+                                       continue;
+                       }
                        ci = ceph_inode(inode);

Also, when kvzalloc_objs() fails (simulated here) the SPLIT is dropped
and nothing is logged: mksnap succeeds and a later write to an open
file shows up in the snapshot.

Thanks
Xiubo
