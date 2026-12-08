Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796773886;
	b=rxh7H+6PkKzPHbYPMnyXEw0gorusxQQADdixFaDshNnnfbb34vWDlpQiziJU922nAVVn
	 em25cfE6EiF0KoI5o6v/vy6hjfYiDnDhcYmQDz598fjPNHdz2wsmEw9aZ0UpeUzSdt8oH
	 qZD4cD8IS1m1yTQhxDJ7R2JtxRgxN/jbpwmbWoNdVy4VhyxanRJRJlrSaqw78ryk7+eAc
	 B9uEWFyIb/jYCOKPYgGnVq/l+GHqouwvk4bf/UnFrFW4rVHOWQbc9GaidhMg8ZkGZJbOx
	 9tASlR4ulvLAhhGkFnY4ggo65bXAYEc5VEPvJrZHgRu2rDXmXA9De/CI70OcJj3aIDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EmKj1lo3f1zuRuE/Sn8dScIdbOA0ijRMFMvLYjTzaGc=;
	b=YWW0Iv1cBg4+pvQFtaoQTSubJWW56ejoqjoSMcRklMqZlUmpGdjhv1gOqHSuwln2ObjJ
	 Hnta0Xl32E143EwYENPHYMtK211fXF5/KF/wlxeFz6m3aiLvmskdl0a3EmiOKiiDj+Bex
	 cozl0fI0Z/nFz5TErlXFY4EIVFFF9qar8rWhGzwwgOe95O7a8UtD41JsYzAm/NvYc/wGR
	 bxJuaU5ADHUYENvTuE18zfkNW/tXN9GDIzkbCWU1MpkjAjh6UnM4go3wehT97sZbo2iFv
	 y3z8q9aEhqAOPHLqDRPzUXNn6vJg1a8/nEc72G8f/erwOHn51KZ0rgFkIY+SoE1ghsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=hLxew5o3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9F7606A32F
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 23:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F9F7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=hLxew5o3
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so405124a12.3
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 15:51:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796773884; cv=none;
        d=google.com; s=arc-20260327;
        b=WUpEMfeaErIXweqh7SGS9G2Fa+Ju8i3czZyIopENOW9uCz3MV1oYG4zjJJZfxvaAG/
         ZDyacmpZbzhwcs5mXtcvwdI7Rc2XdfWQXsL+wBIh4k9YK7oL49y4D8Q3rIR8Bdi+4thW
         xedEVWI04CWPjgWdPPNw7Eq+suhi2BHttz5VYPmFvoYCksoei2dgAqzL9sS4t8TqHdzK
         vxXFGC9PIulcnHb2z8meDgZjo1fyJfqsIH/kpXJlVIZDWfwlxMYg2Se7EzEmF56wRg1y
         TJvBQmfjYV6mSMFhKhGveojhOu3RtJnCYxeybJYoF9BqkyUSWSxwPjJRmuuLPR6CI99l
         PV+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EmKj1lo3f1zuRuE/Sn8dScIdbOA0ijRMFMvLYjTzaGc=;
        fh=7jnwzKtQD7m/WcDwMwGRGne4E3kwLetjZENOTYk2BgA=;
        b=osaxYaeEO6Iwb8Hjw9O4F0iqFIuyVthIvZjS4RAvDE6vQCrhhpfRlYA0ZJ874Ueqxl
         JQUr00GQpLglbhT5sV2R/uPHqXf68ZG6zHsHU7z20wnI6k8H2lndWCZUBY63sFOMI8fQ
         Ul/KSsjL7/8TSN3axyQTB05wLGpmJ31A1I5TCIVfz37sugDm142ZZFI4EIL0ulhqOqbX
         FOHJw51ZdSp9ALbtFBV5nPGCMAyWRjaxx3GJtq5ifa9la30cEl3cFrhWwLa5gpHmL5HR
         vqUnsssXFb/YkeLz8SeGEZaA0jRo2idzqCIkYLqJ7c5WTe05QIA+3QG58gpDkElK3RcN
         BJiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796773884; x=1797378684; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EmKj1lo3f1zuRuE/Sn8dScIdbOA0ijRMFMvLYjTzaGc=;
        b=hLxew5o3PbPGgKFEHKLdWf9kAPKuD3UBjf2UxxHTWOG2pvjSTcpkmZoqZ1mAQDCirK
         gky8JuVswVVBVZ/COAetmLUlYEsX6tZljB2K+uo80S5DuL6iWhj9yJeqH9eTOtZMBRng
         judX762PB6gQNUgfyfSjitWzZ9KLhNT9ibFmRi//REPh0w42iVQ5MrICltOzQN6SMQu1
         1t+RMHtDc2Y9rGoq5rZOCUlGjBDr/MlcsZtr/b4R3Pw3/h38osmuYnBPQclgJSiwe3LU
         BGS1EwD/HwPl/f1RMwZjs90rNQ4zXwxHK5j6Qe/H5osZnhLqEtCrvfnVNA/IHZAhw+oe
         4K/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773884; x=1797378684;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EmKj1lo3f1zuRuE/Sn8dScIdbOA0ijRMFMvLYjTzaGc=;
        b=NRL/JcokbXWCbqTwEAjBgLBP8d450u/fVVuFSw/Mi08BJLtBZ42eDvsDlk65E7G4VG
         TYo2nl6SVR01ZHrQkc5KYpz7lu6POGsfql0tkvGAKFW0KGC8egmzEEeCnVy8thqaqku1
         GYb1zIR64+jX2sul9J6n3CCMFoaPP6I6knsudCfYNop8laoDkGUphSWVZIy6Xt6HVj+4
         gdyx5DIO0veAbOiglWkbkxNI1JL4+Xvy3IAiXpz9RFRuKsC9I6OnmUN8YSQ6l+iK7GSE
         QQCekfe5SRYo8Xtht83eDnxCqtusoXiq6EDnNyZbTYgAICYqusugThW/r4/nRXQSs0PX
         3MyQ==
X-Forwarded-Encrypted: i=1; AL+hErFy4miyUuuT1lA0z3jnX3U6QmksUEJmOhH/GKssTYXn8WcHEGK2kIiB4+oWfqGzImpcrheENBzgatHN@vger.kernel.org
X-Gm-Message-State: AB4q+uH/cXKmsx6M5V6Bm7nKCNBdnV3FSsPTMqfYE5PAPbEBDDTfu6Vp
	J7SZemsxqWAfdN3PxRVzK1YnZXIAiiJwjgOQJ/fgt9NrdWDWSS+1VQz9ED3IME8J3kxYGLvsfmP
	pCpPQPlRiE1pdT03VlYwluBHDS0aAHSlq/z9RcfIJayNlwMtsp+dtF7SNnYUe
X-Gm-Gg: AZFdTZc4sknAVBUNYqdvA2GsaVrkKct4D/U5k1cm5no8be6901TfzHKOZpaUVmJRmmR
	LdEwMgTVxvv9T2emQtyuoVGc4z+i1S28e8+035eTTAUqdmiEWF/iAOf3HPIl5b+Mdux8+eHrIGn
	/ZAzj0IlDybsh4OADtCB4LuD6MUX2gY3l1bWh5rIXsaw4bUEHbdA9BDp/VXmQDGgEkYNOrb0UFv
	s1R+ZS96PCmyDPQa9f9iby5Ln+DlaU5fIkQGvz0sXH7SeyM+WtHeQFbHCcBU18HkhF6/frIBaMF
	bXthtmjQvu8oqlv2AjFBHed5fALE6xCJvkMbxpyRbJe9ufiXkGhbcmn434+UbNa+72wqkMgE655
	v5a9Wc3EyB4P3fXLatvYS2T5DVkW6oluGZbFTH+VWN9S62q2fqRHt+prt37UmffDw1YrUdBF9kZ
	LKMjkxhyjGLg5O2b3Ij1gdlT2Mai9He221DO2ZMvtsYI2NXMm8
X-Received: by 2002:a05:6402:90d:b0:6bd:69a:6276 with SMTP id
 4fb4d7f45d1cf-6be5d5c6379mr476115a12.0.1796773883730; Tue, 08 Dec 2026
 15:51:23 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 00:51:13 +0100
X-Gm-Features: Aa3M54r0y2xmELvCLlM4NkvEC-pltnGwmtCCbnGMpjyhwNbcv4t_BrOeW9FbH3Y
Message-ID: <CAOJNxRLhP-367sxk1uuKyP5E=uZb7wMhmmC_Wtcsppn1bUxBGA@mail.gmail.com>
Subject: Re: [PATCH 0/8] libceph: fix receiving a reply that is revoked or
 finished elsewhere
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 00:03, Alex Ainscow via B4 Relay
<devnull+aainscow.uk.ibm.com@kernel.org> wrote:
>
> These patches fix what libceph does when the message a connection is
> receiving is revoked, because its request was cancelled by a killed
> reader, aborted, timed out or sent elsewhere, and when an OSD session's
> sparse read state is reset by someone other than the connection's
> worker.

Hi Alex,

Thanks for the series and for the detailed reproduction notes.  I went
through all 8 patches and re-ran most of the reproducers independently;
the per-patch results are in my replies to each patch.

In short:

  - patches 1, 3, 4, 6 and 7: reproduced on the base and fixed by the
    series;
  - patch 3: the stale in_sr_kvec also gives KASAN-reported *writes* of
    several KiB into the freed extent array, worth saying in its commit
    message;
  - patch 5: fixes your reproducer, but the handover state on struct
    ceph_msg races with a resend to another OSD (zhuyiming's report,
    reproduced here); a fix that keeps the state on the connection is
    in my reply to zhuyiming;
  - patches 2 and 8: windows not opened here, the changes look right.

None of the runs with the whole series, on crc, legacy and secure,
slow replies included, logged a BUG, KASAN, lockdep or WARNING line or
returned wrong data.

Thanks,
- Xiubo
