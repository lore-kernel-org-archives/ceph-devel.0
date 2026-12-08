Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768194;
	b=RIcdqaWPdJocV1+tn/qTWNJ03QTjvgXFD/zTOiV8drho8NDwARK/Sk39mZ36bTyWodok
	 WB0rd39km+yR10ni+74i3pxm7zxLp2LtA2ONNbbzaUqcGJW17a/yhkOlroW+uol0jNcKH
	 BKYSRw+VMYZ0fCtUqxlK9ZrdosEtgScHVpyzE0UrG453A9uC/Vl0ZRLBs6V5o8U4TIN97
	 BQID4g1zkgCF57SDxwq8dTQ4hlOWGa2kZRVEuzoH56S1RFNz/74nSm21yraJ60IIzE8lJ
	 6F8DugTsGzy2idlIg5jb+KBgUD4JqAvh8LMWCQltv1r3CmzflnGcKrLjwm4fCxX9i+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768194;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=k5Cx6HEhH+Eq3lXdq8IL8RTX7rvMr44QFhJMDK3XeBE=;
	b=ojXO9jtBlkdABDX2HAC2uKipFu6ShlnXX0etXk/i4n3HzXMfYzfLP+uDFrum1zTsnxHO
	 HGEChHV3+cZ+IsIlUxRHUo8r7NdCDjGJuj1NadqpwQ86bOjioZqfz4/qxAXOMs9WS1BYn
	 3RpnfNWGFtMHfOks9zrAUWrrjpO0sgyCQH1c35fe8RsUr+9y48e6ME8uLN1k7fumqxJnX
	 xRUanMyIm8MwY2l8dfEAhXxXg/yTeXv21Eb16hA1fW7rM16/YNabyecl3mPTmWFm6GI+R
	 f9/tmiq0L2c3WrUDVEjzQ6vbMgq1pff9Bd88yl32bt7O2sZow6pBxaEl0hhfRdxftRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D+acsbBA;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kPgtWOTe;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CED606A31D
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 22:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67CED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D+acsbBA;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kPgtWOTe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796768194;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=k5Cx6HEhH+Eq3lXdq8IL8RTX7rvMr44QFhJMDK3XeBE=;
	b=D+acsbBAzldAX5H+cBdzdsxReDaFai040cFpTJ6y6f6N4T8PfDMM4YH0kD3l6Vd6M42fht
	IHYTnEBrv7TS9XX+bOcSDWdIS7X+F3cucZNoS2lOgnfOxoUh2tjjfF7GXu205Z+IRPlzTa
	3Kw1BvSwpHyamoYggSzhIIaSPDJoWZ4=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-74-YWqFS9dtPJa0a7OZw8PeDQ-1; Tue, 8 Dec 2026 22:16:30 +0000
X-MC-Unique: YWqFS9dtPJa0a7OZw8PeDQ-1
X-Mimecast-MFC-AGG-ID: YWqFS9dtPJa0a7OZw8PeDQ_1796768189
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c5581cc1d81so16466966b.3
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 14:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796768189; x=1797372989; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k5Cx6HEhH+Eq3lXdq8IL8RTX7rvMr44QFhJMDK3XeBE=;
        b=kPgtWOTewEpYK9ZZUPRgfehcNwuk6jPWB4gYzM58SJaVwZRnVraD1vUim8yE/MCuqy
         +w2lYxY4RVxT5MS6zUDxOlLP9Nk3VDELEl3QPlkTY++4htl1Lq4dLqlTDS+UJd3JT/wD
         eCwEfknMq3BJnfLBwWlsXSr4od1/BJnxF10qNi6f9ga5AYCPTsc2ZZfEjgclzY1HwCkz
         PiO0hNpALJjuAUVSXFafWvj7l00/jLG2PF21CI3beRlyZcnTSGzDbT4uk1zYYWFIxyoo
         3LcyxkwSDMcFu/IkH4gnq+8u0Fd1qGWF8SLkvBRHG6NIxfcEisgwC93fzKzC+QK7PyaW
         MHHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768189; x=1797372989;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5Cx6HEhH+Eq3lXdq8IL8RTX7rvMr44QFhJMDK3XeBE=;
        b=huqp109aBxJl8MDvkbYLshZxE5jKwow4wsjOsAr0iBEd0LfudSjU8fg1bgX7UMm6Fk
         LpMz3olGDV6jiS96LsZJqogD0NCMLE+CXGFlCxWmv6TqWcgsvIANEgihWqVX8AS83m6U
         ZzUNaddvb7bZc3O0f7eeMUFRdQ0nD0aEsbzy9bFWke2VDOZSQMfJ9Pmf4M6E7QQwm3x7
         B07DxegxCSV3RKrKrvlVpjhi7zeI7hHOYbe6OW/uFbM48ou0SgO4t5q4uoa9Nsa2aOlm
         NW3yO79yyjgpZjP62G7uPk9MHbrGScGUhaIK+8bz/IQJuAa2qX9zhRQODH2TXKXWZMYL
         SU+g==
X-Forwarded-Encrypted: i=1; AL+hErHCSlVGyN0IIDoowEK1RL7Oirly6OldS+qwNNHyl7ouDvEvoyWgKwoBHqCENo+1IJNLNo3+IhtfAWPW@vger.kernel.org
X-Gm-Message-State: APuU4Z8lyjcLDMTIMx2VOZGyyz+YNK1liftV+++8E8HgqMaamWytLMuv
	qLS5SEhTjFMKpx5thSDB8UXtTvVyzE5NiS5I6c7GXXakGlUdJ5WYGKYqToBh9cijIvp2u9aOXC/
	bn3uf1x/W+UXa1f+/VOJbBp8Lzaabdqmi4ZEDiKVNLqnoI40OQu5340P+eVJbIoM=
X-Gm-Gg: AZFdTZd35AVkhCpQqJlW2ljV0+Qg4krJul9BQ5YYAObBE8ojZJfPgrB7Zqi0+puaWmX
	XXBhRZ3vkk7uP4Q+HFxxM4Mv5z8/zIVJnWccBluxhyFjWnYPo2XSXjN2hQy7MPDjauowZ4S+uxo
	mRzVH7VibPmnKbb2r6LxyAP2E8bUP99TcYKSgQLBws34ZN1cfpsqPj/jwA3y6DR8wpT2KYme5LY
	HnBA1Mo1uJBLjxbsQolAq9yu+OtjD1bepAAAgP4xl5JjBgjQiFmI1VF9u846eIwqNX2Ji+Nxue4
	TTpHYWo5Q7gx4jGJ6ke/IK6R/B6hh7Pwys/RfBnw3r5vMP9d+mLL+b764bCLXCPBG77fb3+fgHn
	49taTbfsQGKv6tdmjimLfn6RsblwxDVjMo1o87rqoOS7J5QIOkb3CFu2KJuFw2gkNLEUbkGPLh6
	VM3B9z4yX9NpGMus/PsQil/o1CGMlRnl3RkH2i7YShQKNKEIA4LnjxxLGnUN6yAmEl+UPuLAry6
	yWOvlXOJ8nQ5zWjOH/djAFwO6bp0nmQe6RnFcYqSJHEoSUvQrDZ
X-Received: by 2002:a17:906:2acb:b0:c49:b952:5425 with SMTP id a640c23a62f3a-c559622a5demr45936966b.45.1796768189053;
        Tue, 08 Dec 2026 14:16:29 -0800 (PST)
X-Received: by 2002:a17:906:2acb:b0:c49:b952:5425 with SMTP id a640c23a62f3a-c559622a5demr45936266b.45.1796768188727;
        Tue, 08 Dec 2026 14:16:28 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a61esm16700666b.86.2026.12.08.14.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:16:27 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 0/5] ceph: reduce mdsc->mutex contention in the cephfs kclient
Date: Tue,  8 Dec 2026 22:16:26 +0000
Message-Id: <20261208221626.2521000-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208110916.1851139-1-amarkuze@redhat.com>
References: <20261202-ceph-mdsc-mutex-optimization-v9-0-f7719b7c4f57@clyso.com> <20261208110916.1851139-1-amarkuze@redhat.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Xiubo,

v9's ownership model is the right one. Claiming DISPATCHING under
mdsc->mutex where the dispatch is decided, building the message outside
that lock, and letting a racer set RESEND instead of sending again is
the structure to keep. Path construction should stay outside the mutex.
A reserved nonzero oldest_tid, including the floor from my earlier note,
is not the fix. It would only make the MDS retain completion records
longer. The missing piece is smaller than that, and it fits the owner
v9 already has.

The remaining gap is that v9 publishes the send before the message is
queued. r_session is installed and r_attempts is incremented under the
mutex, then the mutex is dropped, and only later does __send_request()
call ceph_con_send(). handle_forward() also clears r_session while the
request is still registered. Those are route facts, not admission.

Keep the unlocked build. Add a short admission section, still in the
DISPATCHING owner, immediately around the send. Take mdsc->mutex, and
do not queue the attempt if the request is gone, aborted, or marked
RESEND with a new target. Return that attempt to the existing restart.
If construction has already consumed cap or lease releases, keep the
attempt on the existing retry path. Do not drop it.

In that section, copy filelock_change.wait into a SETFILELOCK message
and write oldest_client_tid, then call ceph_con_send() before dropping
the mutex. Include a forward that builds a new message. Leave an unsafe
replay on its original message.

That gives the interrupt path a real publication point. It already runs
under mdsc->mutex. If the original has not been through ceph_con_send(),
clear wait and let the owner send wait=0. The MDS has not seen the
request, so a separate interrupt only races it. Do not submit that
interrupt while holding the mutex. After admission, keep the current
rule: the interrupt cancels a waiter, not a grant, and the caller still
waits for the original reply so a granted lock is recorded and dropped
on close. A later resend must not restore wait=1.

The same publication fixes the zero watermark. A SETFILELOCK is not
tracked in oldest_tid, so it can stamp 0 outside the mutex and be
queued after a later write to the same MDS. A zero oldest_client_tid
trims completed requests. Stamping it under the mutex at enqueue means
that older zero cannot be admitted after the write and erase its
completion record.

syncfs needs to follow the registered TID rather than r_session. An
async create or unlink can already have returned when a forward clears
the session and drops the mutex, before the resend is queued. The
scanner skips a write with a NULL session and can return success for an
operation the new MDS has not seen. Wait on the registered request
through that gap, flush the session that actually receives the send,
and wait for a safe successful result. A negative safe reply, or a
failure on reconnect or forced cleanup, is not success.

The cap lookup is independent of this split. ceph_get_cap_for_mds()
returns an unreferenced cap after dropping i_ceph_lock, and the
unlocked sender reads mseq. Copy the sequence under i_ceph_lock.

Two smaller series points. The commit that first builds a message
without the mutex has to include the dispatch claim and the wait-list
exclusion. Patch 5 has them at the tip; patch 4 on its own can have
reconnect rebuild the same message and can put one wait node on two
local lists. Please fold that into the unlocking commit, or combine the
two patches. On xa_store() failure, release the extra async-unlink
inode hold. The callback that does that iput does not run on that path.
Do not call the success callback to compensate.

I am not applying v9 as posted. A narrower or wider admission section
is fine if wait, oldest_client_tid and ceph_con_send() are published
together, and if sync and interrupt then use that publication instead
of r_session.

Thanks,
Alex
