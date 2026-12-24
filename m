Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102548;
	b=JhmmEc+aL00pzYVFODuWheVcOEd1NQhoUo1gM44iknS4V+EiN6tu/GkgG27shYOsoBno
	 ji0abNrHjSxbpc9OgSc5dpfeX08mud+wG9jb+LuImwpG6yzrTO3dbCn1Yt7DMwyczOAUL
	 NXvfyvkfuyS6uTU94eXoZ+/whp9y4M+Gmc8mopXdnxlEGx1NJE4DdYLLk2VV48xhZ7ymY
	 rEfDpfSz5ZdY1EBvFwsNqHnQo2RIuJv/g4/l0ZL9Z2slCSUIhEmLLCLy6RpEJUA8Usi0B
	 VDtMfMzMs94WiDeGxltL3CIx+tmcJOj/ag7ox/KfIX9e6+zl9SPsjNkn4AA4Ky+MagA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gws6HG46epqwlhcsZ/1/lS9X3PDdJsCzi9UmbmWhhFA=;
	b=i9SVTlO2pcAtxhtWz0XyBekZMwGDEyWNul4xa9o2bHj020d5hehZNm9ghH93Zp0/3zmD
	 09T6lJ3PZzTwWWj/UUPcHrhksz/YVfzhMzKOc3NwjGYdtahSpEB6UTZ3OJ1HeNuN+VhdR
	 7beTaRtn/TsF72EEjirdAOUZNEnUYz1coFiS62WaTtWS6jstV9HQpAsdpELLCtIUs3rkE
	 2Eeqfrp3yqlikucT4Cyl0OilIS28CZE3ieZcBWhKAIR5JG5U2S99IXniYTB+JD8Tajkc6
	 z7BAivlZNlxhlOYh1Ti3M2fRUb2uzrSnWqXlcM6/9+1CbDztBOOsup+2fhmDoBoLaNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=P08KDnPN;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C769C606A320
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 08:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C769C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=P08KDnPN
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55abbe80d3so398292566b.3
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 00:55:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798102546; x=1798707346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gws6HG46epqwlhcsZ/1/lS9X3PDdJsCzi9UmbmWhhFA=;
        b=P08KDnPNA+Qx2GpG79ZKoOKlzfiziXRaglfKUd3Wf1eftwnwr9xGdNVUArriBFWVMZ
         ogser4GIo0nghsMz0vACmsVHoQLOi2P3ie+V8oqYZDyAR3cV3hqlBXmu9RspxRFPJryD
         4CmTHuQTMpbL1S6aO8EOAw+YD2b2wz5FPlVAdfdD6/BWBRNAptRMltWEoHFBZ4Hn9VvW
         p9nGAw19V8VoN6pI8hPL76hvR3vVOHJ0oxayZrKAS9SrX/8YLjA3Wogb33R8yO04vKFD
         8D0+GsPK0iJDcTxW7Gx+nelw9T6L1A+3u62WY514zI1LfC2zmrWqctcnsGyimKHY9JgR
         q84A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102546; x=1798707346;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gws6HG46epqwlhcsZ/1/lS9X3PDdJsCzi9UmbmWhhFA=;
        b=Yrrz+7SJLYhLRDri5mq8YWAYsHC03JAiSDU2MiCu5d2xdu7A+KAHZ9QwgoXS/ef3ig
         pEDKIId/tRtBw+DTZGJKoUIQ3qxfUTg/2L17/O2t01vBgCVQHFa63SnM+hRd6iDSuFiT
         Ms520OoSmIDEbPf37ekU9VzNYZDkw/v8Sp4VnU8kEy/Jtfk+hvlIlBCBLyN0zmnFTZTt
         HTrvFrSKRaaqBCXI9j9k9G/qAB3vbUDlK6OVR8GNzYh6UJI7+z1lE/UbZkdTJLnTNJz5
         ur0adrmh+3OeF8PzJvPKCM0wEgO5k9LM+zl/884nk44xVLn+F/kwHYgSdXMaxUvYV+8K
         Yc9g==
X-Gm-Message-State: AB4q+uEkyM5TPNnjrBdgsHRQ1NE9dPKXVRnG3U2sMOw/3FEhti1UCg7H
	kPP//nJbigCXrNJY+h0dAquqclmRNfe2P9DZK/QMbxs1YaFPYxOnllN5wCkYlZrYm9PDO4E3z2K
	M5Tlu0xA=
X-Gm-Gg: AZFdTZf0GlrkwYoeqLOZrBq7MClhWH2UFauqn+x8V25JO9feFHpHTXGNzBrfc97EXY8
	v5kZc5Zcui53anU2FeDFTp52z8dtnSk5Wed/9PkCvwgKxX0QhywFixlWYuZTMP/Dw+m97Gsw0Rf
	Ju1xifhR1nJdIgMprojyZNhtZW63jGCj4+mthmKvYneo13C9uX1deBkbaEIAVhv90M43yGR8wCh
	mlHz9kO4iNP+xkDnPWBwaVCyxDso/cwpBcsEk/JBX7QRDo7MEfafD//78V6o4KJIq2TqUQBi5+A
	azM3090GoficXwVqvGG8uAhicNYETurie4RPJHkRyeW9yMXLtODjaoCr554fKF79aHA0giJaOee
	HZGvmS1WanKpp9HwTW+qlDNcQG46Vvuuu5i2BlVCupmutGTb8SS+/jdVrtUG4zi5QnKRnncY3fU
	iD78vpki2oEA+C/J5aqsgs4ED2ZxixlhaBjnIq9l3kRuv7FQzgNxXXLs22XdPpqnU6vMPtIZ3jf
	8tOby/4prx9PGMHvybN8wHRoVsHqoGF4U9U+MnIFUmcAdu8xPuNvT22GJd4lZp7P797zVciB5AW
	5n9SmQQTI8yDI+biYwTm1S3r2QVJVcPvQGaiKLVInk89FQevzvWFFbd0a0RQq0tEtthIv2d1Lii
	XT3PEgeQJcy3z+WRAYx9u7GDbbTxrz2bNDWEerYU2kVRIYnAS4gXST+7wkN/EdJ8Dj0f2h7SuE4
	mQNWdpo4jl
X-Received: by 2002:a17:906:478c:b0:c4d:4e5f:b138 with SMTP id a640c23a62f3a-c59ea818facmr564138366b.20.1798102545919;
        Thu, 24 Dec 2026 00:55:45 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbd3sm12558015b3a.54.2026.12.24.00.55.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 00:55:44 -0800 (PST)
Message-ID: <2a9cee36-3ad3-408c-a3a6-75970145a0ce@clyso.com>
Date: Thu, 24 Dec 2026 09:55:40 +0100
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
Subject: Re: [v4] ceph: parallelize object copy in ceph_do_objects_copy()
To: Alex Markuze <amarkuze@redhat.com>
Cc: ceph-devel@vger.kernel.org
References: <20260831-b4-ceph-copyfrom-v4-1-3841c930bb31@clyso.com>
 <20260905180009.3453362-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20260905180009.3453362-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Sat, Sep 5, 2026 at 18:00, Alex Markuze wrote:
 > Hi Xiubo,
 >
 > NACK. Please respin.

Hi Alex,

Sorry for late reply, just missed this thread.

Thanks for the review.  Both points are addressed in v5.

 >   1. fs/ceph/file.c:3183: Drain loop waits on an empty ring slot 
after alloc failure
 >      After the inner submit loop, the outer loop always calls
 >      `ceph_osdc_wait_request(osdc, reqs[slot])`.
 >      After the submit loop, skip the wait when `inflight == 0` (or `head
 >      == tail`).

Right.  I reproduced it with an injected allocation failure: KASAN
reports a null-ptr-deref in the wait, both on the first object with a
window of 16 and on object 2 with a window of 1 (every copy into the
middle of a file).  v5 stops waiting once the window is empty.  With
the same injection the copy now returns -ENOMEM when object 0 fails,
and the copied prefix when a later object fails (window 1 and 16),
without a splat.

 >   2. fs/ceph/file.c:3250: Local truncate_seq bump does not hide 
speculative writes cluster-wide
 >      Parallel COPY_FROM2 can leave destination objects past the first
 >      failure.
 >      Delete or OSD-truncate the speculative objects past
 >      `first_fail_obj`, or go through MDS setattr so the seq is
 >      cluster-wide.

Agreed, and the bump was worse than that: other clients and the MDS
kept the old seq, so the OSD cut later writes of other clients to the
objects as old writes, a truncate on this client was ignored, and this
client stopped seeing the file grow.  Copying a sparse file was enough
to hit it, because COPY_FROM2 on a hole fails with -ENOENT.

v5 drops the bump and takes your first option, which needs no MDS
change.  After a failed parallel copy, the objects from the failed one
to the end of the window are removed again:

  - an object whose copy succeeded is deleted with ASSERT_VER on the
    version COPY_FROM2 returned, so a later write to it is kept;
  - an object whose copy did not run (-ENOENT, -EOPNOTSUPP) is left
    alone;
  - any other object is deleted;
  - object 0 of the file is zeroed instead, so the backtrace on it stays.

Each delete holds FILE_WR and FILE_BUFFER references until it completes.
No other client can grow the file over these objects before they are
gone, even when the task is killed.  The window is now only used when
the copy starts at or beyond an authoritative EOF (FILE_SHARED or
FILE_EXCL issued and FILE_BUFFER held), so the filelock cannot move to
MIX during the copy.  The commit message lists what was tested.

Thanks,
Xiubo
