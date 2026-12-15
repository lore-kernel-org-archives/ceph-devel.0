Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342290;
	b=gyEgr7ENYSe7fMQ3y8f7GQrFoHCNGapEGUIOO3a7UjnceYiJT4dX9vSuXNiqWwFaJdQn
	 98FRE33CsicggrufdhaJmCHueqeusfqcs01O2zx20XjdBpFz0GVskaNA9RK2bR6QYSyoW
	 6WjmrGGVFrnfI/XbAeODJIkNzINJigNF96q/9Uml3FMEH/boVfS37gRhGNUNqZ4xRfcNL
	 ItRY7Im2eHW5WfleQKwcM14Px83V5fUUlcMlwiVCEoV1YXrj+94DARL0SZ8jzp93rn7Pe
	 hwgUlWH2zOEkW+jE3YrOUzOwh6fjl2BQw25YdVei2igifEAYWZr39ZcU7eHBj4Atgng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342290;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ra8jowKGYrn8vShpqDpTW2ZDfJi/oLHQMtBde16sUug=;
	b=KA8kojHETQUl7S5WbaSQsIn+DIVIOAgE6B7x3uE+bxM10zYnheYDJwkLNK9mjiGqUKR0
	 wbN55H8z7zPCCR0YxLrPysTOuJbXZNmdtMGlDgnFVpRNvvWB9y6fkicrqpFKm7roxGkR1
	 GG0KiH5MK7u8dww/xtB0sg/zXXvzu3sudrfTLH+tqZj2+U2Ie/ZtkpxiAYYIhFmmmXnKa
	 MMQoJKTq7AlfyJ1s9jfDQYJIpMUMP1rfe0SnOY1eBFlbDD+0xvRvFrv2w3v3Fx1A6mm7i
	 q1nYXOzed6djVaTc4kt5dh9/D6LIcltsjybILneK+1b9wVxX296PHTCZzLmMpBqsMjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QCX98vIa;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZyZEqPt8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1B4606A31D
	for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 13:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QCX98vIa;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZyZEqPt8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797342289;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ra8jowKGYrn8vShpqDpTW2ZDfJi/oLHQMtBde16sUug=;
	b=QCX98vIaUFUn/QVqPAzPkqpO6+zt7AchVwh5oaU4gAZNBNOKa+YH+boUtTtlkQqTlOi6sP
	KA3RE18mOm1V3RQkfpcR0JRpEM7pJZPy4+SvPfDwzuba3ry3MAPWhPeXM5kFjfdcknQWOS
	Nz5z8z5J5ux3EeA6C9621qQN4ELDm2U=
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com
 [209.85.208.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-287-zmhAgXwpPoazA1j442D2mw-1; Tue, 15 Dec 2026 13:44:47 +0000
X-MC-Unique: zmhAgXwpPoazA1j442D2mw-1
X-Mimecast-MFC-AGG-ID: zmhAgXwpPoazA1j442D2mw_1797342286
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6b9095eeb5bso655999a12.0
        for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 05:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797342286; x=1797947086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ra8jowKGYrn8vShpqDpTW2ZDfJi/oLHQMtBde16sUug=;
        b=ZyZEqPt8bmyI67cQd9WZ7yFegoRn6d+6M9OO+WRqUfOm7+gbaSGyTXL4ji7jBaaxOC
         fribG4KruXdlyMZPFPRh5wADR82S6df8EE/uSzmuMEucdLEvAB1xwbBZP+ojhI/Gr9LL
         PooBevXVfpbLbPcLRbmTDqBXRpr/fxPgvl3RoY7YpJLdHJwsy0QU5QmqONeLBlUAkVWZ
         I9ZuMsEqM0AyPPTHFtwCuqQZcgfR8u6x1NW2cFHvwGxNvV+9wsMQ2j8Y64H1KiSpT4Ol
         D/StEDoQGd8c7VU5+hcnrTRt9F1X/ZNtx4qVRCsbk97XXuatGHL1RfP0Lacl/53olEjy
         htPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342286; x=1797947086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ra8jowKGYrn8vShpqDpTW2ZDfJi/oLHQMtBde16sUug=;
        b=cMMYoU0NnsZ14uUsUATAoX7PTsZRNT/Js3+llvb2JH+E4VU70t/PvD39ptxOhsGQjF
         wVaNbPdox6zbuOE47+wIUu1iZseg6BRRuhf1O1oHZaYo70JKESwUiQYidqJu2xracJWx
         fH1f36z1dachXdlz0BrdeHjOroeK1fE5jvxoFBzpdFIYIbSIztMxJTlmHZvnJ7JOWvf6
         hMTp9n8TWbY7NUKEK7IMZukMuOtqa3XRMOmeUTtWb+MFc63DU4/zcv5t6/1UvH78lxvO
         qcRsA9sMtFKcBZFMX+1kmHkIoWBIEpp8g77+4mg5SrGvfN7jNnjTEaGXyU43yblyfn+D
         TX0w==
X-Forwarded-Encrypted: i=1; AL+hErFg99sGrWfun5QJwikRCAL9MEQS2ZLMiH4ubaU1vTHq4EAkKmJuoamghj2r4IDuqj9YzMcqR2Igq0fc@vger.kernel.org
X-Gm-Message-State: AB4q+uGeRK97xGHpbFgPaxdYWrFS/5rHOOPUQtqP1wY17G/P+/hVlgoh
	7SRURnYx5+4CHBFBWLLsYT7RmJWPwDPFA/11R/c3RgHp+aZb9EAISmca9UECDgEnLFlugBu1rm9
	/qscVl0ieOWApzu8KStgGwnQ/vQbuo1wmTuRQ8vXZgUQU4O3KsBT2ouB9SP9Rbtg=
X-Gm-Gg: AZFdTZfpvL8DByKWhra6XX8dt0jvYtkpEoEMwapO7WHQUUxTq9fEx7TJ5YgqcCTiqZV
	st7LXSortR3ebIx68oN6AejwPfSxqT2LoCpqkz/KZWw4/7s/Pb3b77kQ6fsTCdiWNA94K3qiuzh
	5JBnc/Z/N6yVK7jk8/Nl9gmFobQ7nkcc0moU8IBZlCyy931ohCr5PBUYMqS3DYkwKoCPubZqEAp
	syeUVDb8XP4AI1gMWH/ySBHZUgmP1yb9V8R5v1PVY9WNhd02aiQ8SjzAOd4Um8PsDjsv22e1ZRD
	FJhNS1dnIfvRb6kY7CxL5m2jk4miv4oNjEV06yizXFHShD+UqoqW90M/kW+gX7D13s/W3l62cF8
	7XEZo5TWsiY+Tl4hoZ2atjMYgSGJTd63w3SRlAHk84Z/WlWqhmD0YGOu4+Do8+f27N3gKF7Y1h3
	xlrvBocTI0L3mzFiPhRGq9Oq0hzhuuhzdgpl5E6M4axdGXtMr2uIdLECQ0vtAm7W6vlV4shk82j
	Z7Lkb3u8aXSvd6r3m+gnyV7liRjhkI81WB7TKAiUnFyn8yBJLx8
X-Received: by 2002:a17:907:da2:b0:c51:9b3f:454 with SMTP id a640c23a62f3a-c564b3a66e4mr216961366b.18.1797342285884;
        Tue, 15 Dec 2026 05:44:45 -0800 (PST)
X-Received: by 2002:a17:907:da2:b0:c51:9b3f:454 with SMTP id a640c23a62f3a-c564b3a66e4mr216958566b.18.1797342285424;
        Tue, 15 Dec 2026 05:44:45 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578931b5sm62240066b.58.2026.12.15.05.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:44:45 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/4] ceph: don't block the monitor dispatch on s_mutex in check_new_map()
Date: Tue, 15 Dec 2026 13:44:43 +0000
Message-Id: <20261215134443.3658249-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211-ceph-mdsmap-dispatch-stall-v2-0-34a0793914af@clyso.com>
References: <20261211-ceph-mdsmap-dispatch-stall-v2-0-34a0793914af@clyso.com>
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

Please address the reply ordering and export target retry in the next
spin of the series.

handle_reply() checks the connection generation under mdsc->mutex,
then unregisters a safe request or puts an unsafe one on s_unsafe.
It drops mdsc->mutex before parsing the reply and looking up the
target inode. A map change can close the connection here and the
recovery worker can take s_mutex and send the reconnect first.
When the reply finally takes s_mutex, ceph_fill_trace() can install
caps from the old daemon with the new s_cap_gen. The reconnect didn't
report those caps. Just dropping the reply here would lose completion
of a safe request that's already been unregistered.

Please mark a reply in flight under mdsc->mutex before changing the
request state and clear it after trace processing and result handling,
including error exits. Have reconnect defer to an accepted reply,
dropping both locks before waiting and rechecking the session and map
on retry. If reconnect wins, close the old connection before dropping
mdsc->mutex after the in-flight check so an old reply can't pass the
generation check. This keeps the inode lookup outside both mutexes
and keeps the wait out of monitor dispatch.

An export target can also miss its only retry. The MDS can be waiting
for reconnect after replaying EImportStart even though the client has
just registered the target and has no caps there yet. The worker clears
RECOVER_TARGET before send_mds_reconnect() allocates the pagelist and
message. If either allocation fails, the session can be NEW with no
NEED_RECONNECT bit and zero caps, so delayed_work() skips it. This
also affects deferred exports: __open_pending_target() has already
cleared the pending bit. Without another map the MDS can time out.

Please track the outstanding target reconnect separately from the
queued work bit. Set it when scheduling the target, retain it across
build failures and have delayed_work() retry while the rank is in
up:reconnect regardless of s_nr_caps. Clear it on success or when
the target reconnect no longer applies, preserving the open fallback
once the rank moves past up:reconnect.

Thanks,
Alex
