Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341103;
	b=Lxr5MWw2DhDEuFV+6AR/hvsPFXIkG7vKo4e7tMKAue04VwvmZyBJC6SBwSVdHW4ZxKm4
	 kEvu2yHrHpiXPopJggFWxJIjZ1yEmRIk4X6FoXOmagPObKPX1vwLd/xWlNiu+itugKLrU
	 dufwG00ynPxlKq5HdLkZK2nCe6ZpGdYPhRMO4V0KzbaSbL/k/uebUqhm25Pp3/w32y40s
	 N99TlANr4OkDniRld6klmEn9eDPqCDXpvEEed3NdyB8cYqQfDd2znlwKadGerZAawPFBs
	 yo8uKrkQfjVJPyft39SenfW/0/Wzcw7jvADYK2yGjK0G7zO0JtyALVqi+pMSmMqBCOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341103;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Q6+p/fBrVlBWrA475QQQzKoY0ynTa9qUL1S5jLA/QRA=;
	b=NrbqalpERopCUIlChz2MJxwgeHz4qHpJQ5VqOy9/6mLSj09uW9Dpwc5Y7n9e0hTbkmmp
	 8HcLCmWshqQkpu6yhxjG6bE8EsvEGsTg18r1mDDmENcAnq4IcfVXc25+7EMiTIllGjhCB
	 zhnF4FlQQxcQRQVJnS06xDdursrGxQOGLLuuOerU/0pvhGh0WcIySukOZtGZT1vouD02p
	 9ibwVG/M7zEdfT8H0OSEvBLkkfdtCDtyCFR8d5yaF7p/YiQao0ngFvaLiTv/ftuvHRd5/
	 nWYu+Aeo9du6Zm3htbBQFZJFiYXO4o0vddSYbGh6vhWY4lk2TzQjuYAJYaw3FuUx9kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JjFqrYPh;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EaEaJ3L2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F59C606A31F
	for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 13:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F59C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JjFqrYPh;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EaEaJ3L2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797341101;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q6+p/fBrVlBWrA475QQQzKoY0ynTa9qUL1S5jLA/QRA=;
	b=JjFqrYPhZ6gLFObLxUc0MGIPR+zGyMt+vF9+u6q6CjC5q1MPL3BpRfIFvuEt2mr4B542kO
	kAS6bAS3W1Rg+9hTgBA6z6g85zxKTciRSFxTBzF1iS+5nhk9EiUhpi+TSiLMxmZuHrPkzW
	0byIh4VmALX5jd1pLCmoOa6QYvp2yE0=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-645-8JwEk8r3Pg6_dbf3s5ejYw-1; Tue, 15 Dec 2026 13:24:59 +0000
X-MC-Unique: 8JwEk8r3Pg6_dbf3s5ejYw-1
X-Mimecast-MFC-AGG-ID: 8JwEk8r3Pg6_dbf3s5ejYw_1797341098
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c556c467cd2so81309166b.3
        for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 05:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797341098; x=1797945898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q6+p/fBrVlBWrA475QQQzKoY0ynTa9qUL1S5jLA/QRA=;
        b=EaEaJ3L24Z9WDImahvIjZVW8N9jVqvjQVSiaSS/v8nwbV6WmI3Kxe8xu7RlWVn6265
         wrkhI8LHVMGPZcZ74qTdn6pqwuqYi6cBU1j/k+Wt+j42NasE44yp7OxwPwZapEwoVFMK
         DLH2QH2q9e+TbzwpqzNVxutqXYzAkpODtl7PJkZfTH/gfEv/cQ7wRPi8QgP/DPJvgU02
         zUzSfFr9oybXVvwg38jsFgOAU8YFUdWSfJl9ni+bHXBnohmDbmtyYk8QONZ08jtdaabZ
         Qn4a6NDWADX3gjvIyq5Sk+0WvUIhpFTYeM0Qtprw5dGPx2Ivo2w+RwEJ0nBB/R//VPg3
         aKKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341098; x=1797945898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q6+p/fBrVlBWrA475QQQzKoY0ynTa9qUL1S5jLA/QRA=;
        b=bA+8p+8ikMgwW4ocB7UlJVK06h3uiM1/GCgflynXGcgVr0gaPBnfKFTgqfQTgitnRr
         IjMtw7Zh6mqorYjNI0G3HKUTkDSOK6zoLXuhYJYcahM23DGK2ABxb9OtpMftC7esVVpc
         URbjIoeJgPFMs1GD6IPtsXrdQ5vA3q0P17DL1OsadOYLV/H7/XtlTOdVmEJ7Bw7rGM7M
         DrHM0SiIJpg3hY8nT6ER+vjlXQqP1fEe4f+swQonmW1XYXP7ro5juWShgaNdIgrkz/md
         axUU2AEzH4xjZxmJm4Ils7LiuRq7D3vqI6aCXyH0BL2qu59bSjcwrMhLEjeCBQTsz0jC
         TXtQ==
X-Forwarded-Encrypted: i=1; AL+hErGykn6Xlry6EcfzocOvla3Xq4BLGko7S5uRWcvL/hOVOCmCW5T2ChOTXgGkQ6tzP+81N0vpeljzcbxz@vger.kernel.org
X-Gm-Message-State: AB4q+uEJE2FyiZvevkMc8HUZl1F5Qhve2dRqtIRWrJV1TyMDbbVl38/Y
	Ysvbki+r02Hl5JTGeTUKrY1MypHiNTqkYaWosrYyhvWuty/Jxnm4U/v8sCxKgYxO76I6ZRzma5w
	SmF8ccfoP+qSOJZrNBbz/HQrqkw/unOJ/OvkyfwgKC1Kp1AhkPbxA2TTGsqUhEt8=
X-Gm-Gg: AZFdTZfPErboZr798/5Hy3sJem3gClYuNXvMeMjWLMVAhiOxlUbMpLoo9E810N6DDJK
	SkmGVoYZ+gAqqrzV2zO78LJ7GUJmcAHxTGjiXfe+ZrOQMApjFH615J9Dx6/lBwOZnLHs0ufen4E
	T1M91bo1gtiqb1YFV6KEvK4RT9cmsQvJLCEIiFoS+bpMiUhJk6B0LZp8L/X7CAR4m4N7BmqSUVQ
	TzcAkXxa7JcWaS9U8USItx0Q//BmQ3q8x3uGHZnNavS1IXIwb56tcDYmoPYFCqCZRDjTB3JdIJk
	T4Z5eaIyIPEz56Pth/q14K6G/HH7/1xUPILItWKPPy0JV9TdzjpQ4l7ZJ1pTTgZnc7Pvr8Ecr2r
	dS/k5nIqQPKiPaiMrJXaOAMTKL2qUsPLMEqYrNvhZpclwmUXcuDeloMGtUUoP7crbbclS5RtCaL
	dqrntlrCjXEQg2VORRFiKS+jKOqPh78sKFO1W5nDKNnZAexus7E5ASbqREBZ8UpWjyeYneVLcOc
	SZtsPVz82dgJmwaAK6Km0OpuZ9gphLsZSoPRIuGDs4jexU/JSbK
X-Received: by 2002:a17:907:3d92:b0:c55:9f2c:c345 with SMTP id a640c23a62f3a-c55f384aaa2mr575940966b.19.1797341097870;
        Tue, 15 Dec 2026 05:24:57 -0800 (PST)
X-Received: by 2002:a17:907:3d92:b0:c55:9f2c:c345 with SMTP id a640c23a62f3a-c55f384aaa2mr575938466b.19.1797341097281;
        Tue, 15 Dec 2026 05:24:57 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783edd3sm58347866b.45.2026.12.15.05.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:24:56 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] ceph: don't let a mapped write overwrite other clients' writes
Date: Tue, 15 Dec 2026 13:24:55 +0000
Message-Id: <20261215132455.3651188-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210-ceph-mmap-no-overwrite-v3-0-260336a2ba7d@clyso.com>
References: <20261210-ceph-mmap-no-overwrite-v3-0-260336a2ba7d@clyso.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Xiubo,

Please respin all three patches. The kept-folio path can lose the tail
of a completed buffered write. Head writeback samples i_size before
locking the folio. If a write extends the file within that last folio
before we lock it, ceph_merge_batch_add() clips the extent to the old
EOF, but completion cleans the whole folio. Please determine the length
under the folio lock as get_writepages_data_length() does, using the
live size for head and the frozen size for a completed snapshot.

There are three separate problems with pinned folios:

* ceph_kept_snap() saves a copy, but both the changed-range and
  CMPEXT+WRITE paths send live pages. A pin can change the data and
  restore it before the next writeback. The OSD can then hold the
  intervening value while the folio matches the saved copy. Use the
  same stable image to find changes, supply the WRITE data and advance
  the base for successful ranges. Keep later changes dirty.

* ceph_folio_write_done() redirties the folio before ending writeback.
  WB_SYNC_ALL can tag it in that window. ceph_process_folio_batch()
  waits for writeback and then skips it, so fdatasync() can succeed
  without sending an update made after the earlier request read the
  data. Flush the gathered kept folios before waiting, then lock and
  recheck the selected folio instead of advancing past it.

* Across a snapshot, successful writeback leaves a pinned folio dirty
  in the old snap context. A later write can loop in
  ceph_find_incompatible() with the folio locked, even when there is
  nothing left to send. A dirtying unpin may need that lock. Please
  let the old context retire once its data is out, preserving snapshot
  ordering and tracking subsequent pinned writes separately. Don't
  wait for an unpin with the folio locked.

Please rebase on testing or declare the request initialization fix
there as a prerequisite. On 3f90412e989c, ceph_osdc_new_request()
initializes op 1 first for CMPEXT+WRITE. If message allocation fails,
cleanup walks all ops, including uninitialized op 0. Testing already
zeros the entire op array. When rebasing, please also reserve room for
the configured allocation hint and pass it on both kept write paths,
as ordinary writeback does.

Please note in the cover and patch 3 that if ceph_folio_keep_base()
cannot allocate the initial copy or dirty range, whole-folio writeback
can still overwrite another client's disjoint changes.

Thanks,
Alex
