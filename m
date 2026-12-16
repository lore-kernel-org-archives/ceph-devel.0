Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436286;
	b=4tTYni3XNew26TYqOxzz5lmtfl0Ql38ee1DW0/C1+k/jeIABxT4FOSYxVRSxUZsca/Cy
	 Pa8YiTqoGTfmTqvRBgPICkZ3GBlg4AlWeFj9osjcyMZzfUxm5qnWhJrYrTr+5o2BiKIUt
	 bZ9gx4nI9aMeDBVdQIefQp92ETNgVuoIfo3VI+gxlhwPuXzp+yrHSOdBCDYMOCnNQBCnV
	 qG5uWYXKx2CN8UQmChbP7ffzlw6+UbbCDdSlV6x6q0zpRZhYU4LmIrcxewWM0KYGxIk6Z
	 EmQ7xvVazwHDfN6v3JslKujF7n0VtzyewtmSNI/bOJhZDemcLXUT/IR3GzhSnjet3rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IdzXlnJbHj6dC5cg+39mmBU4mfqd0net8QOf0X7MgJ8=;
	b=10H0+p7lpqyBKWuMp6Z+YiZ1PMpfocP1l9bdwQv7iPGdAtvbKN5YVyVRXw+pl5KzaRH8
	 EUUkvcnBpmcv+o/5Z9WEY3vIviHgn+QjbACzse83pmfvd0iCrCklXaxL5k5MWQhk8SGnb
	 o87wRDSfU4G0tnx3tQIlS3U6tit79gDRx4DDn1Q3Q6aKqzZjegEIBEN08HI5tl04hG7+z
	 L0LM2g3U7YEsjDnxvKOghzb/1YwWLkQd+3gz60AKQBq7NYNzZccDo4Myepi5zDd9yy5J9
	 4ZA6HNla9zRfLhtooE41hIrM2nrRW5K12vryIKTXPjsvjD6RQH9EqUYECURSVuAwTHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XbymaJzq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2659E606A326
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 15:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2659E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XbymaJzq
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c521de65d01so191420966b.1
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 07:51:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797436284; cv=none;
        d=google.com; s=arc-20260327;
        b=Xm8BYsw9Mdw5BKOqh97upsMWEFpPBJe/XMRayNeqN5m3S6tArfuwhirBZpZnCdY68N
         PUp2jJdj39A7q5ooMcbtUQA+xJKa/7605EVyh/wjckW+v/H62OC9txpBjFczudZi1E0k
         ATFMmKvNmTk8aOQ73wiEupkMkue4bzu+Yr6Uys6fiZY+YVPOhFf/yv5p1uQe7hPx4Kx3
         AiKJCoxf+w2miOcJWkLYuanE1pUx6etmS/poOKdrSRsqDlbjenaiRX67fZmF70vzNpt4
         pkc/Tic90UkUjV4U69cKKZElJ9KAv1DO+mx0GN6uhYmGo05kLDnixWbn+9C5FdZZyqVV
         Jnsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IdzXlnJbHj6dC5cg+39mmBU4mfqd0net8QOf0X7MgJ8=;
        fh=Rc09IfXjqbRMqsjO47LKOQtunq84GbvvJ/7c/0uIOVQ=;
        b=d6KJ7YQnAO7Eaemq4UtQ3/lo4pWZ8hDGV/rcsUV2sghzg/KiBwb8tthVZLwxGoAjs9
         sRINvyWUTvUZyw4x//kfaz7mPaFEQwOlrp8vJR523JgyWGXPaAeTKYBM3V3RSBVhGBFD
         mpaYg3bbgkeyTe03iVG0nKcUENUvLaEqmGjsXOeDmgB/TG48tyXmGqusdQzTn7T+Ob7c
         G5S7MTPwdG8sny+oKSSsOiMpG4xD9+C8eRxVeYBQxqRFPZyddW9YqaTVAOxCR49Tq4jc
         5N5E73d2TuoJ/SDOCqmHARafl8179gpUT+JBh86Sr7E3oAt2mfVhlSf7LopqfFSdczIV
         OnUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797436284; x=1798041084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IdzXlnJbHj6dC5cg+39mmBU4mfqd0net8QOf0X7MgJ8=;
        b=XbymaJzqNFt8g+xgpwL+EX6MLqVxoYA/WvycP/2Lb2S1iFxv7X7s6A8LLICvs2vDeM
         qShsr8lAb61HBTzraroCiejNCYChQ8Kaz1z0qjRCyUQD7ayU7fA0lnEoDTbGWIRnQ71O
         01vPZ+J69bxmcc0sJyf3HOLZNxoLx1bagvPIPcz1WJ7Zt4U23bSXA/Ewt+SecAHZdRHN
         pFPnsUxdMX5ghBJoA1YS7BmYNnisefNcIXAeEzUNZcDFIapAzfQuYdUObgAmObzjJm2e
         O5lkFI39mg3jG2+FGl8W2f/xv4JrtVNItAJBKbxP+4xK9yRinNvYgkndg+NeuyLsPBw/
         2mEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436284; x=1798041084;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdzXlnJbHj6dC5cg+39mmBU4mfqd0net8QOf0X7MgJ8=;
        b=qyDzgOOpkVtYSH/t2T2kYonN+W+4XszOzHqs7+2sr5JUSL8Z067zBDaij034mFSpb/
         260NjiT5U2PUnFFtdquRY72m1QhOJh20v8R36bohHOJLtAot+Lp1JYua8xgXUhWrP9tM
         rWLM4Odua2dR+MwY1rfLAkpteQF7MoathA9oYtIEz2dHN6IGhiIYkuRxCMhAx61n/UO9
         +Sr9NJ+fBDRU9yR1GzZcs5I2SX+uYIwnitheuj1gE+NnHZeVzLg6PfGEzkGH3qs2y49U
         Rrd6MCSf39m0pRxmA2l+eDmKUnlag5q1yJjzsYSc5mEtGgArjWbeajCKjVzYNLGrVLia
         1lPw==
X-Forwarded-Encrypted: i=1; AL+hErFyFUGle9UwK+dJeHM9g+yV+u4sQlJYIE81PitDNe7iCNN4swxUuHF1ruB9e5guST5eKEMGMjYTyEkl@vger.kernel.org
X-Gm-Message-State: AB4q+uFf5s7TBk9xiG6SNGFuIuDxYHVJEozDprL7Ub4KxQ7BIhncWPHe
	nMfJkEFxRYrtgFfjf7xWbN42nWn+D0G7fUdgrGgSFDyYbQGOLH9/EWbTgT566mscEsyqwMImIPL
	A7vU9QWNDCOLsWtQ7Aey5Fs6gGECzPl7EcFSMr1iWrg==
X-Gm-Gg: AZFdTZeTwwXR1qddn7Q5FZh2CiHk7wQdcX0NxhnvwR4fC6BoUc6KIOGGlomQbGrfFuC
	8x0Pcq5l0QA+V2xolaNEBUtruW1byzaRal6qGmzQU72PDaRnrm/hwRn9H6HZnB7fBJObyXkCWfj
	UQkK5kICEONNizUz0aYIYPvRfzcq5up2E8U24T+jTvO72d+uGDZOLntJ7wGkypA5ildB6c9rPQs
	PPofHb3JDYCJsVsiiAZLpxUW8nv5QPpc2XeUiztVlGS9TJMIE5kW4PRnOjhAowarZTp5exRZSf6
	XNpWXZEBwdx0lcHcw/09yZzxRDPpdolms051Z6MIbsa0vTX4CH4NIRYZ0Q7LcfpA+vMQoB5BTSP
	2eu1G8baJoTchhfFYrJVLnoNknMLVmZZoyGVDXMFWHBQbFk/X1fOia3tG5vySi53nze0enSwiSJ
	2KrGWNygYh93k=
X-Received: by 2002:a17:907:3da7:b0:c3f:84aa:af0d with SMTP id
 a640c23a62f3a-c566e51e00bmr322389066b.18.1797436284610; Wed, 16 Dec 2026
 07:51:24 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214110600.3744103-1-max.kellermann@ionos.com>
 <20261214110600.3744103-2-max.kellermann@ionos.com> <CAOuZWzyYQ3rcOb5o1thg4XEhHUrFXmeJ+SoP6xQbiwnMCN=UOw@mail.gmail.com>
In-Reply-To: <CAOuZWzyYQ3rcOb5o1thg4XEhHUrFXmeJ+SoP6xQbiwnMCN=UOw@mail.gmail.com>
From: Max Kellermann <max.kellermann@ionos.com>
Date: Wed, 16 Dec 2026 16:51:13 +0100
X-Gm-Features: Aa3M54pNwjTBD6kGOQZUuSOGurDNmLANt8XhW0OSqB56enxhNMHbq5-5cKgyg9U
Message-ID: <CAKPOu+-oi04y7SYUX8zxUsEy1fJ=KUt9P-AO_T4e5g7jWJsy=g@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] ceph: validate the split lists in ceph_handle_snap()
To: Xiubo Li <xiubli@kernel.org>
Cc: idryomov@gmail.com, amarkuze@redhat.com, xiubo.li@clyso.com, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 2:22=E2=80=AFPM Xiubo Li <xiubli@kernel.org> wrote:
> Two things, though:

Both things here are older pre-existing bugs, and while fixing these,
I found many more old Ceph bugs, turning my simple bug fix into a
rather large project. My stgit stack is at 15 patches now. Sigh.

Will post v3 soon.

--=20
Max Kellermann
Principal Architect
Hosting Technology

cm4all | Im Mediapark 6a | 50670 K=C3=B6ln | Germany
General information about the company can be found here:
https://www.cm4all.com/impressum
A member of the IONOS Group
