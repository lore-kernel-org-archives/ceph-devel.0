Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797214173;
	b=oCuAazyKo9a4qt7e2XjKVnO6b9XkIdhpeMGqgNFtuP5q0PtZgsztjYf39nHAZ9DeIQmC
	 /TlwS2kTx/Hp0CWs/nMMm3gTARHg82epkc7us07PXTBo/mAlFvoInsBz2JPm1aDdFWvVa
	 gjSktHlczHRpRzZrho76nb0bw9I9TTM82NgLaMosnDX9OfxamRkhdw8ryPVgUAV+6zeiC
	 BsKrGqnKE0/jPXiPM+rFbCt86vfuBJUM8jwyJgPqMPzTuBM3w90Ab6fqOTo0n2+ByOVpX
	 dfFKnweVdC0DdBdvwNvnHxLdy/RC29BHIa2DlIrJvI3/e5m/MAeXjrmEl/Cbe3JBqWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8otlvrTRwfL3nKN9Kw58y2pvsRxNLm7UzZ+c619CbUo=;
	b=KLbZ1GKkvrAYEmpJ5d4VQfNe3x/cyJj6rQJDQSFuL0BL+8U8uBJkrB2SVsoTw1EOSFWk
	 QYy4P604oTZHN07umCuuUSDl41k/jp4Hd/DYZ+MAqdwja0/C4KJYpibj9A1tcQTHIvWC1
	 43xLXSAthT7qHghIq9afSAnCBASC/XNjyLrVUn8zpOP1xZATqQXQqv3po07zl7eY3zjkT
	 7I9fn995n1WyvSggxpMCNjjf/jIC/pX3yAu/B3Df1dFtt+3+l86ik6U3rhB8giRVR4SXl
	 JAzHYW7whiUPZeVRKnDu4wGn7Kd88jcEhtZDSwkGkaiFiFfSH9PdUP8rOB0MSsQplTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=dtKjyd+1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB3E606A31D
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 02:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=dtKjyd+1
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3377530a12.1
        for <ceph-devel@vger.kernel.org>; Sun, 13 Dec 2026 18:09:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797214170; cv=none;
        d=google.com; s=arc-20260327;
        b=mbpFROT7qHf7P4rLSDoeQmDjH06IIeI1iJmRrpEniG0ufHoHcFKIUh7NxwuOOT9xNp
         gvwVsne+p4fOyT9xTZKIb4e1H1IyCvMGaOmSI4LyZWQlvhSLVPPQ97XbMb5XDE8OB5sK
         nyDoH8gX+uyb9lO2chegMn1O7482q2f5PpETUGmtdBW1pD0JHbXHIbhQ88JOvldfH66I
         /geGXrobq58y6ogyrmkBzYiISwD5oHOcDzD49kICMKp9qiJZblJVCdZPv2UjMBKwGf+v
         J36gQ9hGStkekugOwKOuIPXQ+s0eBRS9E7ynntYG8a8UFTKanskuzb6kg7x3Vg2DlWiY
         tAEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8otlvrTRwfL3nKN9Kw58y2pvsRxNLm7UzZ+c619CbUo=;
        fh=9JsMlnZ9iao9uvgvK44JVPLg6BBzZejRJqxCjc+vqlk=;
        b=S2xBIoIgCe3xAk05Pt7DzjD0Cp46Eb7rvr4bjyerEkytsLJZvA+7pDY9DEHT2bD0O9
         cdQ+ELKRbLYlxmw35kzdiBuW4WrW75/DloMJP1hUvGOboyQnp6Opp6A3tNKhvZqlZkCC
         6reURuCaoT6VaWUHYFgNw3tixeO2/Rg28+MHnXJ+AIJbRViXvAmTG2p3rAwF6RQT04hP
         7JJp8G6AnV0A68pSn8kWGuFI8ZQ7cAQ0YM2GDBzxNtNrYxTggT4i/nzgQkg9T7VV21OO
         6mRB6R5JEOQggDFn3dJMacTd3yppWNMfpqitGvjHQDoRnSiwiHIsOiIxDMXEvirFh/QD
         rNzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797214170; x=1797818970; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8otlvrTRwfL3nKN9Kw58y2pvsRxNLm7UzZ+c619CbUo=;
        b=dtKjyd+1JIbS0tnGAt7/s1NFAo7GY6a5Ssaw0VA26tXTa9HDN3byi+sZa1OnzcTsZo
         1iEwZ3c2FDFxztNpSRbet+uIg76eetOVj4kX+HWt8ifQ9iOFO5TPU4BcLKtwJurtt/MU
         mSWCsFuBBYFbXWUaZPUEMvUviVa/tFEbasCYDuqGXQG7/qnQHXNKWblYgW66E6odNsBC
         OKQHS01qJyu8PDWS/TzmX8GWWjgah3a0WbWheKbGP4EqRePA1ENL/fFIw8Wsr/T50ja0
         mszxinz9b05ZPmWlGM2XPPEzq/oFBKtoFVtI8rWiXP3OVa6rSUfxXCfqxoKtvrNaMxds
         H0nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214170; x=1797818970;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8otlvrTRwfL3nKN9Kw58y2pvsRxNLm7UzZ+c619CbUo=;
        b=HonlNz6UyQ/l5c8/ElgVSBw6qVjltQ27x7Bkwy6srylPhVrAYNv029tD12fpHkC5ON
         oX+ySI+CfcT/T1W+0WBT4+UedK0q1Frb1tQGhjduAgnlJxnnIImECGJ7HlpRXJbVE9YM
         y0DeAz+dEjLt8L02lkqeF3g+sf5yIbX7GtsE7ymolFw2OpB/LK5H3XnIjdRQ8MCM1fEV
         fA/04v5afmXHD5PSlopCJdF5lrhu+t666xpddq565Ci4ZljpHwPuruwqbIA6kP69jp7h
         QEmp2jcC2hFEvMcf/bv0ZiP2z/vdv09NlqN1pMR3kPPUZfOcIB63Yz4o1qdgyi4Ux0Gg
         LSNQ==
X-Forwarded-Encrypted: i=1; AL+hErFiZgqILwq36n1aAC5+LuQSveF8AsX7TYby4diS1KG+Dz2N1xZphqvBBrV2Uc1CqdFVrFPTtdowYA60@vger.kernel.org
X-Gm-Message-State: AB4q+uEb9jnsfFYZf/jaH2T78AQgzd9n/CKI915fW7Bl39fZsQbnwgFB
	Iwn22RmKvBoL2CdWBAJBjfSXXuZmF+pweyIGWpPkMc57r4ejUEtTYonTBBWJUAVySd72Z6i8TTj
	M+womJIgNZPIOPACqU48VLKnYIWvHmeewQPYkp1upuw==
X-Gm-Gg: AZFdTZfy6xEDbUugkqb1r22VMAl4JimxS0KjCSarZ3kgpBSoN6aLcTHlrUzU3toOrbm
	I88MdtMALSfeljTfJnaPqDI0aZbnxjQIh2s6hFyIFKEGajxkAFpzNKDZdaM3Zpm80tGbfi+nm9B
	o5yXkVIOamJ0agzwOmeDVVOmM26lasdEh63I3K6KgWUEfmQfAdNK14QjoFQ3GE1p74mV8xMw0zj
	PIYNaxKOReuIFnxkIO9Y9kN4JMY0hkXlG/emAnnrzpm9+VhzUo7msNh7ZRYBQlutfGesLdgTaZr
	PE46k37n+eClrNQqy1FkIW5sQy32YjFSMjbCBd1h+6a5Ljn+5dyQvZlg5CnnpoH2Xa2KtRPzMhr
	C5eFWCLd2Dr+5gyvjTrk44vSgoXTvj6dLFtKxEI5CBTeVO523N99ky2xo3z9Gv2eXrMZoBJI50h
	juX8cuAIAqKY/cByqdaauE9wob2Ho=
X-Received: by 2002:a05:6402:1d4b:b0:6c4:3497:40ec with SMTP id
 4fb4d7f45d1cf-6c434a685d0mr1846906a12.3.1797214170195; Sun, 13 Dec 2026
 18:09:30 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212142147.08125f55bbd2@meta.com> <20261212143231.2876056-1-jamesburton@meta.com>
In-Reply-To: <20261212143231.2876056-1-jamesburton@meta.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 14 Dec 2026 03:09:17 +0100
X-Gm-Features: Aa3M54rv-3D41G5K9gkZpBsvJn5OuDIUcOZzgLloPLXdJX2aabctLv8lXbYonjo
Message-ID: <CAOJNxR+sJ_uxABWrq1MD_GBS6E-VsHWCNUTLBJOfxpPRHVUweQ@mail.gmail.com>
Subject: Re: [PATCH 1/1] libceph: validate AES padding and challenge length
To: James Burton <jamesburton@meta.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi James,

Thanks for the patch.  I tested it against a vstart cluster (ceph main), with
an in-kernel test hook that takes each real authorizer challenge and replays
forged variants of it under the real session key through
decrypt_authorizer_challenge().

Results:

- C0 || R || X (X = last block of the real challenge, R[15] = 0..255):
  without the patch 16/256 are accepted and reveal the last byte of
  D(X); with the patch 0/256.  Same for ms_mode=legacy and prefer-crc.

- Mounts, I/O and forced reconnects (sockets killed, 6 rounds) pass with
  ms_mode=legacy, prefer-crc and secure, both on a cluster issuing legacy
  AES tickets and on one issuing AES256KRB5 tickets (where the challenge
  path is hit 13-19 times per mount and the new dp != dend check accepts
  every real challenge).  No KASAN or lockdep reports.

Both halves of the patch are needed, and I think the changelog should
say which one closes what, because each alone still leaks:

- Full padding validation without the length check: C0 || R || X still
  gets 1/256 accepted (padding 0x01), which gives the byte exactly.
  That is the classic CBC padding oracle.

- The length check without full padding validation: the R probe above
  goes to 0/256, but C0' || X, with C0' the first block of other
  ciphertexts under the same session key (they all start with the cephx
  header, and the attacker sees many of them across reconnects), is
  accepted whenever the last byte decrypts to 14.  4096 such blocks gave
  17 accepts, and all 17 gave the right byte.

The exact length check is also a protocol commitment: a future
CephXAuthorizeChallenge with struct_v 2 and an extra field is rejected
with -EINVAL by the patched client (I encrypted one with the session key
and fed it in; the unpatched client accepts it).  The obvious relaxation,
requiring the exact length only for struct_v == 1, does not work: the
attacker can take C0 from a ciphertext whose first payload byte is not 1
(e.g. ceph_x_authorize_b, struct_v 2), and then 1/256 is accepted again
and gives the byte.  So I would keep the strict check, but please note
this in the changelog (or a comment above the check), so that nobody
loosens it later for compatibility.

The code itself looks good to me:

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
