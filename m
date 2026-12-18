Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610384;
	b=JUsIeQLBEWWRhCZ6WRczUj3if+MPgmd3rE1b1wKdkGpwBKqrQU91JOsZPvL2wa0PMH0d
	 Rm2owZPBKxo4pf2WhPgks12EgrrVo5xzNxgcBiV2f2BF0DMSN3gTE7b0XIfiNDT3Vd519
	 EAgfD0HWaKMKNczn8N4kiF6S/wxM2KfB8YOKwvFSGUhmYfic2f5yM1yPxX6Ze+C0rFZYY
	 9T/nPXjodwxdLrA5/hxzdGp5t5jB+SvJrIZdACJB4DwxYFUHBvEapxYMf4GF4KnZJNF35
	 E47+hzfIW16hnKxsXU6XO+ylC25zLQPcVjRPTW8jc174BTyThdXqFKzZ8HIOw7PY5fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610384;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GzVYKUfWIg2T+Pv6AcsJSaqFYXMm0l7MfKbL/7180To=;
	b=ZqUI+6OlLANYrq1WjeAXgkWJpyITsJbVqJPFkO6ddISOKulEndTp2GRNeOyHTQT5Ijx3
	 xarH18P69yIg9u/KMaeFnxX8zsqG6naNTszl0O5HHGtyfp0WZrx6kmkZ2IGNR5nQX+LUP
	 mhtLJTj073BPID/mgW7ehVOKN3kdpcgmaP6VbXRJWjVnZJzdBfrTQbkgtXPIgRRACUH5T
	 088EtMNv1L/7v2bZZ+U4PERn91hF2ZKDr8Cpxg9mAjhMbAnCItgiv34TKsb3HQgky+mr1
	 N+7nWgNjqXNctxWf53p19tGf2DnbElIOVKLkfKikDWKvYJl2cBc0m6rTWep6w1p8VwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hx1eqx1f;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GXBlOzoq;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92FF606A683
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 16:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D92FF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hx1eqx1f;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GXBlOzoq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797610382;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GzVYKUfWIg2T+Pv6AcsJSaqFYXMm0l7MfKbL/7180To=;
	b=hx1eqx1fU1ox6Ov6mLaGQTC3SVnnxc01nRJMTRn0cMTTjuIagrZnIZP6PdKZREKMKAQRUx
	0bfmWC+D/QdbwSS8BILsC/4UepKmyHH47sqSNx1F6227ymZNEV1JUylKymh1WG5d8XOKpH
	jXl+pZS7TDD8PhQ+RIro7VEzP2HDcWI=
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com
 [209.85.208.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-600-R13dPhfHPmuvOWfDNW-dTw-1; Fri, 18 Dec 2026 16:13:00 +0000
X-MC-Unique: R13dPhfHPmuvOWfDNW-dTw-1
X-Mimecast-MFC-AGG-ID: R13dPhfHPmuvOWfDNW-dTw_1797610379
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6b56221d367so1878165a12.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 08:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797610379; x=1798215179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GzVYKUfWIg2T+Pv6AcsJSaqFYXMm0l7MfKbL/7180To=;
        b=GXBlOzoqnJhnwJFq+2Q0XnVXwuVL0NEn1Zh2kYSxOboFJ0L+CnhuqakFesoYvyePr1
         Pk2krTY72JIqS5lc8K2FPMMYEKbagX6YAjZf9ygYc4jXyBdNGE4IhYDTq6oR12wA0Nhk
         Hejmmjk6gVl6gmF0nnwSjUVdKeVvmT3chOlepBfjFOTHmKos7zdSZtTuyf3tDX5UpiH2
         cbahkEByXRS2HQhdrfgBYzRu0cG3XzWcZSlS5igyvMVVKFl0MWrh73LdBpeve+QjiuwW
         TeuU0Bt5TqQ6mVgU62C1jBCCzXUn5A+oidCv4V0yX+exHOV58JL1vjp4zaF5iJ97krfQ
         i7zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610379; x=1798215179;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GzVYKUfWIg2T+Pv6AcsJSaqFYXMm0l7MfKbL/7180To=;
        b=VbMwQLLmbwnrO0qMu6Ts6KK3mnS2Jma6XRuy447+FAgZGvXWhsVKG08EZjysmr+ENr
         XirMh5A+LaFWPs7PPcqr7u8X1aVOpekfsO1ZrMxGWcMuOyjOmytB6xTUwz88SxuzgSnM
         pframEVUTRW57LS6xmvzoTPcIwUs0Md7UlU4OFjoyZ5Blol+nNW3Y3jSXh9COkNj84ro
         sxBPLLsB5i412rwx+HTcbsvA0WZ+vI0pW9uP1vcvtguw7uCN+x09pzL2uaOs2YGsW78b
         4HaYHwmiORQ405JC/0taiUlZd+S45uFAffvmri9zXqRSU4DjrsrMtDsgANEbrSXZomYC
         E0ZQ==
X-Forwarded-Encrypted: i=1; AL+hErEU7bVB4kEzre1csbjI+NlVzkfzgb9YolyJ5w0QrR3mj3Ooxy/r2j5Gt7mXr2IywobXQVshZ5KCdLam@vger.kernel.org
X-Gm-Message-State: AB4q+uHtLkN/ua/dz/TKbt1dFyob5TI/Iv1QjgVVW1ONd2o/LfW3kxvP
	m46BbLcGnQUsdKriaUesHy2tzTDTcfroJxmazzgttL7/kVDjUGMpBCCGMHXhEQIjYq0H269EZSK
	sn4T/5hHm26lXduT6J2GoD/nJQSFg8+X+dgVpDFk0obazV8Hd3BPEIwVYvfxg+ZdxY79cbp0=
X-Gm-Gg: AZFdTZdXga7gqT37qX5jQeGZtfQdH6fzn7/eIDFO1Eiq19CQCmQ0XJJVAcOiDUArWA+
	FiHYUFkB00L3DuvBwvxPhEl8w62wspSN08HebmL7wbOfhSVxkMnumiNaXvw0i8H5jheYC2R/72g
	OGli51y7LWJzXzDVaebhU5ApmiyDdzuoDNQK+Uup/vDpBWd4xCGBlqFiAhcIJlJe+AZ/lW3ct0G
	utMRnN4jl405GKh0L2JLsZr5+L7AYGOY5uWiATBqYn2Fyf0sJ0Z47pJTEq6B0sJbfflH7Iydxia
	Jlypc1Tzns3bru9QxKiSbCEK84YgX7V4RBtmQnc1OopHKUYzfRNfqUINWv9nYVPIRWBG06rgBFP
	m9SNOaVAKkQthfiKDt/lcnU9j+awnZpuIhHpYRlwEVcTK0J7PPVSmYJvesS4FGUniKg1gR+zh9g
	Cd3iFir15g+xybFa2Ody0SB8rbN/XVvw+DM+ZNklUmra6EIcZezTUzWOjrMWUtSLfcfKP+kM5Jo
	kKzYDvu32m875knh4TBS1qhlefvjRVmlboofp6i3UX753sKKBWn+/nXClJuy3g=
X-Received: by 2002:a05:6402:194e:b0:6bb:9224:d502 with SMTP id 4fb4d7f45d1cf-6cb3557caf9mr3686580a12.37.1797610379132;
        Fri, 18 Dec 2026 08:12:59 -0800 (PST)
X-Received: by 2002:a05:6402:194e:b0:6bb:9224:d502 with SMTP id 4fb4d7f45d1cf-6cb3557caf9mr3686554a12.37.1797610378637;
        Fri, 18 Dec 2026 08:12:58 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm3425834a12.10.2026.12.18.08.12.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:12:57 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Alex Ainscow <aainscow@uk.ibm.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	ceph-devel@vger.kernel.org
Subject: Re: [PATCH 00/25] libceph: EC direct reads, pool migration and EC pools over zones
Date: Fri, 18 Dec 2026 16:12:55 +0000
Message-Id: <20261218161255.4032691-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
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

Hi Alex,

In 12/25, a single OSDMap message can contain both the epoch that
forces a resend to the source and an unrelated next epoch.  The first
scan queues the request for the source, but kick_requests() recalculates
the target against the second map before sending anything.  The force
epoch no longer matches, so the request goes straight to the target.
For a delete already applied at the source, the target may have no
record of the tid.  Please preserve the outstanding source lookup
across recalculations and skipped epochs until the source answers or
redirects that request.

In 21/25, forced unmount can run after handle_reply() unlinks the last
child and drops osdc->lock but before ec_split_finish() takes it.
There is no linked child left to record the abort, and both success
and unanimous -ENOENT bypass the abort_seq check.  Please check for
a child abort or a changed generation under the lock after claiming
the parent, before copying data, reporting absence or retrying.

In 02/25, a write paused because its tier is full is still linked.
If recovery releases an earlier backoff on the same object,
handle_backoff_unblock() calls send_request(), which clears the pause
and sends the write even though the tier is still full.  Please skip
paused requests there as kick_requests() does.

Thanks for picking up Xiubo's packed sparse read fix for v2.
