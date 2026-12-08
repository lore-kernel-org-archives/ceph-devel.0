Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725758;
	b=NLiCAj5ROFq+fD+Jp6pqtTqLCJGKGnY9dCZaGZdKPZtAJekKzRluYfMLoo7dl1wJKLIY
	 rCE/deAANobaSYA78HScrKoJOHrmlvMb35A8wMGj0dSsVT0gimHTGvV82sDDq7gIHugte
	 QZDrBxM6daYi9hqbl7285WFC2zNTlfi81aRAtc3UX5jNLGy2x0+Pl+8WfalrCdPBqVpkA
	 D7JzHx6+TArF0kzxwdYxduIWndDDK4oncAcLOu/yfnlm6qTpDHqiCtVB58AIybXGC+Trp
	 bz0u2Ezz1mvPtljPzf+c8cerfhlH5ywqnX/0XwAvaLgd8tzlrWyu/TggKDthNLwhwHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+32i3LFcP+tnT09gx/1Ws/f7hg5jypQr9jM9TCftyFU=;
	b=BWj9QVspTnMbAjOEkhvAL0vv2yHYqLPHAPehRZu6yY7p6TH9Fvpv4/af7iL8loWW/9B+
	 +kDVHsTs9epR6H1rlkpx5+eQ3pg7/n5LXS+m4LA+mS7irQirApdHSfH8b4lK4b9Ox7H+U
	 jpccWC6jWhRiaWRBv5t/A7ojCOLpBZU/fItrxg0xEC6kcLa1fa6UysJDPn7XMDGynCcBM
	 EoFhYwiOkVAeZnR2Y7WSHcIFq7+81GpAapWaZHyA5LjM7u7bQt5d9AgEGvd/7NbHIAMIm
	 RUJAQzkjAg2L2dLODKoDnYBmGAdRojDTwAEZJpluUuH3ooF0jN6N1FXnwlWM7SToLCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXy4g5JE;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB27F606A336
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 10:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB27F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXy4g5JE
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso335900a91.2
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 02:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725757; x=1797330557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+32i3LFcP+tnT09gx/1Ws/f7hg5jypQr9jM9TCftyFU=;
        b=tXy4g5JESEDJZ3gyRBGH9HdvV7MExAyBosws8+5qariAH4PK8+/KR7hBJsuxQ60wfl
         7KRHI36E28h/svngksYNilKltCQ6+2cM4MkXAZu6c6gt3rOJZfm12/E+91AHjpoSXvFo
         SyFiPJBywRjw9JpLFjVoYSAEY6++ZWx/S7vPjVMP7D3TKIxbB0j6h/UqQ2wDh0z9aUEy
         a9Hwl5el2fDw4X3OCpYcvRUv4eFy4OCgN5qPaC7DhlBdKCAW9UitA7whl7RVz59Iz2Hm
         4SOAcCUMXhtwNlSUQlk3X2bCIe+2qAUfOHYUYOAw27xPg39T5H/xbtmnUqT2AoLBEnho
         Djbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725757; x=1797330557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+32i3LFcP+tnT09gx/1Ws/f7hg5jypQr9jM9TCftyFU=;
        b=dOxgFJZw8sRndmHErLjHEMulnUn5b16VkKtQrFMs7CLFVoOG3xMiU3kER0r8N6xQg7
         D2Yf0xHX0kC0UHapTqUcveNwKv2OjDg6KajAxWiQ1OeOB1AzUUnZn3Et879Nke9in4W2
         a1H6g0FBfjG2q0a/ks5Ij7OMgUVrLn5b9c7GnnmpdLx2YTHa/NUQuqYrlWbXzeZkNiiF
         fQpK4+M9lYAVn8bFPhwhTBv+/PaBl+nNzrM16YwSc028wBbW6FL6KbjFa5YyL7YTygG3
         tTrSYL5RmH23oaw2IC+g8ArNOT2ELhg/GgZ+tyUMcjyzBBhph6MNz0MVNDbjjnLDfSHi
         yBRg==
X-Forwarded-Encrypted: i=1; AL+hErFLqnywt4E4RmvywKMQv2GHRC2iyV5FIA4+gz2sI1VTSyeSeRyIIHCcJnAYGmPoWj7Q9kL5lmC8T6BI@vger.kernel.org
X-Gm-Message-State: AB4q+uFxTyFvHttwejGzWg8gMx3KPXDHMM0kfEfku9tvbnk5zZ/flpDH
	Jzj7V8+QVPb9ZKjmA5/ySDU3jrTXYS8MI6RPqdraJzPnJUqXY0kCKvh3
X-Gm-Gg: AZFdTZdSt795ZTPsr64CMVA1Ocnr6W7QcxOhkjwZYnhsjWXXAT0mEBfJSBDHAupMOST
	gwBebuYMPlb8VrlkX+0uSirvBg6+56O4gGD2SVMFwd5ui1pY67NImb5FrCPgSc4bHMZuspB0ohb
	/RJHOKHVF4xbodc3Yha9ofsmuPAdubaT8QTz/AiLWPd8Hg5daFXeH7I8ttWdpIaqDvKCJrVIpsp
	CQzDCmawe33Nb28P12U0PuUk6Z22/0vSoCqeaYbDRl3unBmrFPpFQU0E3ySAyXjZJze8O+0zTlM
	HWk37quZJ6sAXrR8XVbUza4phYwh9lNBbhlyx8j72pKpY9hl2b0IN+7lJXvi+WBs+ipPvmXm/M8
	6ffkAyGJKQbhxJK6y5rU1SLYOFk+Xi3lk2GSPjZcmmTByNPuNJS7rusbGpJTVyb5eahYaGAqrK4
	aIxoM4m4gGYgRBI3Anpx4Mg+qCQdeIjk+iXZ2p7eaI5VXw6uZNaglLWm87EjofuD3WtIcXQHIa+
	7NrVaSuiB60A8ISdk34mkAl/0nEKjuBhvYULzND87C0krclDm38ppkVwJxFHUJfubXJdTQGUbuJ
	uuXGnpTqEOS+BA9b6NuCYu3C/5DTBx4YaABWC+5xKRUWw9mTfoa/HtA=
X-Received: by 2002:a17:90b:58c6:b0:3b5:32db:116 with SMTP id 98e67ed59e1d1-3b5e06a0844mr10992481a91.27.1796725757295;
        Tue, 08 Dec 2026 02:29:17 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca72sm3656538a91.4.2026.12.08.02.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:29:16 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Zong Cao <zong.carry@gmail.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org
Subject: Re: [PATCH 0/4] ceph: harden MDS reply and cap handling against malformed frames
Date: Tue,  8 Dec 2026 18:29:13 +0800
Message-ID: <20261208102913.1635288-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <CAOJNxRJMWxNgnkkB4UntyHqQqkn_--cCT2Uj6gKuuNMM7P3LSw@mail.gmail.com>
References: <20261206205549.1573571-1-zong.carry@gmail.com> <CAOJNxRJMWxNgnkkB4UntyHqQqkn_--cCT2Uj6gKuuNMM7P3LSw@mail.gmail.com>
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

Thank you for the thorough review, testing all eight fault-injection
cases (including exercising the LOOKUPNAME is_target = 0 path at
runtime in patch 2), and verifying the .snap remount lookups,
open_by_handle_at() reconnects, MDS restart replay loop (9000/9000),
and two-client fsstress workloads.

I have prepared a v2 series addressing your inline comments on patches
1 and 3:

  1. Patch 1/4: Convert WARN_ONCE() in ceph_get_reply_dir() to
     pr_warn_ratelimited_client() so a mismatched reply on an unlocked
     request (such as LOOKUP from ceph_d_revalidate()) no longer trips
     a WARN in ceph_get_reply_dir().
  2. Patch 1/4: Clarify in the changelog that keeping the -EIO check on
     the second dvino BUG_ON() pair in the locked dentry block is
     defence in depth behind the early check, and explain why
     iget_failed() is used instead of discard_new_inode() (unhashing
     the inode via make_bad_inode() so a bogus MDS vino does not stay
     cached); also label patch 2/4's !parent -ESTALE branch as defence
     in depth.
  3. Patch 3/4: Clarify in the changelog that the !info->dir_entries
     check in parse_reply_info_readdir() is defence in depth once
     op == req->r_op is enforced.
  4. Patch 3/4: Add a comment above if (op != req->r_op) in
     parse_reply_info_extra() explaining that MDS replay may return
     head->op != req->r_op with an empty extra blob, and document in the
     changelog why this check must remain in parse_reply_info_extra()
     rather than moving to parse_reply_info().

I will send out [PATCH v2 0/4..4/4] shortly.

Best regards,
Zong Cao
