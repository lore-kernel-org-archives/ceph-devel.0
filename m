Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796723569;
	b=uDWRDCBfC1p7hwSmCOaoixxKgPiLqWtyWJ27xwCdfbMkwIYsnXB8PRIFCmolKOdoEhZF
	 y06+YsJtLzFcZARZoYPUSL0vMoHF0nNGT/5/jIt02Px5bGDZL8/3ce92bKKp34249nZAv
	 UrknLV3sCYeHsYklLbahkI59grySdtabVVO46PwbGXZNp4amxuXkWUdUBId6dyboJ6COl
	 NL8qLaLM7qLO8SjZOl+ixiiCN7ETQTP7vaL3BWTQALnpvQ3Hx7EqYXJweLaKQQyZEu2uL
	 pi3+2FO36/rsejFhap0rZQ5/LSyp6/eD5GU8aoa+AVlrBL0kHJbEF8iXG4XwzzVjdoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rWdQiPgArq3L/AyQk9Yua6bw7I2Dx7F2yzNHos/H2uE=;
	b=YUtp0mIHWF+aG3uwi8rtpg3DtfyiH8aFABQSNh9eWJhjpFX5KNaHjpJziguIQhAdQxsI
	 UTt5CUbx0LmPY8+kz64tRhKwvaFmmQtVVFXC8S6R0EuPFhgD0JiZ5OgxLOdGLlPqIuWXk
	 ArpNddZyDwdST3eVZEz69o43+h41SY2CHGB7ejLm4syx/9YDaSOiGly5hYMfzMbYyc4gB
	 kmferullnYsZQy+miAP5yVyeAVO+k7VJk7dFxIAOBVZEuQDVB3wJnbRzzEaDdzkrnvP2u
	 FgUM63YS6KS89KrbqRpuqgdQwcqkAKAz9yHJVuW8aGu/EajmD5ABSkuJAD+EROzzg/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="Od/9nFCo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B83606A31D
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 09:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Od/9nFCo
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so5393011a12.2
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 01:52:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796723567; cv=none;
        d=google.com; s=arc-20260327;
        b=Q9dakJzhPLE2+WFqPm7ple15SNTheoy01LZxpVAxlzgEi1iCS2B74LehQAEcoxI7Ta
         ijcHis6vZH7hpKdHMDalJ8ruUfRdFZyQc3L7WmuV7HUX7gnB3PPa8LEJqK+hXpG4bDd5
         N9j/iJ4k+bHi8qnoJ/GqXBOmgl7hEFoy9jK9gdVa2tajtKpx+trhzfcoKRWgmXylulAa
         E98ygXx6xIGjqkhA/gk1oqtbG2mNUbFN/GHB4najYAO2A/ex2TzLUSHdwf3XeK/MxbWZ
         r2OuWA+s2GCn7M+JOR4dMHdxlnPZe7mLoniFrlphlr6UevCBwxRtgyR1gOoBTym7jEgf
         tTBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rWdQiPgArq3L/AyQk9Yua6bw7I2Dx7F2yzNHos/H2uE=;
        fh=QP/Y1/51uRQvE/tcTBrNigEFLM24ZP113aaxs5rvwD4=;
        b=pBgW2or3R9yjWpdZIaoMzMdJa0U8F6ESjEe9INgdPzgPJiOnGT7zcZkEt+74Pg2ZMh
         SsdMZ4Lx0GjTrAIyP5DbFHpMegDKNY1UnBWNn/lP8tjyG1u2rcXcIqTI2EvuZMM+QnpI
         68exWSFp/1YbzsSiiBzQo1Vo/n4kqmtnJNb6xLSAxmTT/Y5waiGIw6Ztm6r8Mu/Bhmjq
         PGyqKpRAzVejmqggxnv/E/9qrs5WmSLNTnNPBjNBU7h7GWRYIi//McIcSE8nAMw+UR6k
         8/S8C5rGfx9MYQdi767agWwSsx4U0NRjR8szukFr1fYG52JHyN6mf/cGMkaQ8w6H8kY8
         PHbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796723567; x=1797328367; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rWdQiPgArq3L/AyQk9Yua6bw7I2Dx7F2yzNHos/H2uE=;
        b=Od/9nFCoN0ZVf51fmEKcFt9rTXKriiDhOCXPAw9y6SwIgCF6Z8Red/8myiAWqhIsSf
         Vc1YdUfI5OhVv60my1zaMdNwIse4SurB5Q2bdLPjWenG5nNIC7vp7WTEAY5vmjSsYZeF
         psBDWtoI1p+zTWKQNGrzW2lfp0z+c3383AtQLFLgVtFMX8i5UnIbImuz61kwhGgSevlJ
         gsLQUqMYpQVmoEi+C+3RZwtC/92bbhF7KHcrG3qZz7xeH7hToVKFkBWgVTBA5S6K4O5w
         CrhdaxSSRWS4PTSDAiS2Id/RbfyZwyebU/oa/1qIvMgU3belrtq/If7tUX3SfpYv0ouL
         QYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723567; x=1797328367;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rWdQiPgArq3L/AyQk9Yua6bw7I2Dx7F2yzNHos/H2uE=;
        b=CfvchxKstsnforM6jSA3gzMloQEooZKpRWD/p6ZhoCTOghcWj5jiCjZMWg5j70O6cJ
         me0sobFo0sLFyYI97vEM6H8u6hAhspB2HpVv2O7WOwrx2RZ4MpA6XP4RZzZxeQBl+WpK
         bJtF8juaVUrU0czq1rzZmZKBFUQ1h94MnQ1D1zIFx1aoAiAVx2u6x8t0I12l6dIoY0dC
         sKqtmW4dnCPCF+49fabQsjZb2mBKWpkadQfgG2u+BSmRlmh1v2SNkRpvJtsBLDRaIU+l
         ug2zLpP9ohV5mL7ofjXwchkDX8qBGxb+RLkioYvHT+PnFQezDqBxRjjrbSrjojeD6we0
         LHPg==
X-Forwarded-Encrypted: i=1; AL+hErHei7Ajd2QZ4y5rAAevUArcO1hTIzlGzMKcT+94wfAGjAc87f/Umi944NkAp6izqcJ/RkWtO9kHvHIb@vger.kernel.org
X-Gm-Message-State: AB4q+uGR9rIfH5c7jTKLzA223h3GkjuceBBCsPEAy0htdBCbyAdi3hf8
	ioKn1VFiNDKy7mDQ+2gEftxNmNBfhsHXzScK3vTPLzgIgK2Luhx8hF4EXA1PhsKYzWSmB5tHZ+n
	KtXx/Z3GSrTE+qRDdVdihRzBYRG1gG3nymWjxnBPepw==
X-Gm-Gg: AZFdTZccaq8zpnb4qwylAiAe0EZr+RcIyH5YpGfiF0Ln8OXqUNEM1G/tJ/Hd3UmvTLG
	iP3DEPyVTxoqtIwqw+N9byUlkPLdQMLDH/4ydYRtVEveIb8pFV4j9CeZ4pSt3L3+twuDdTpuhPm
	AQA4TeW8fZVI5OJv28irRT4NXanS/lBQXmM4XY6cXB3ZDK4bw31zn9DBqHYhzv5aMY0gqDZ5BXy
	LQ9OfXL3SZQOkM7ykJNohoon7mB4PfGqDaxZKdCmJv5u0JBHj697+jiFvPbBgfvCtD2W7koLVsY
	czVSV/wJ1TkNQBH4t4F+eaUDtLopsaESqmKxMlt0JArtVMCAqeYE1Kys0XDLGlOcNp4mxd5TEpy
	ek8p7yOyS5bYdhUCI3OnRv3y2BefxM2g1LHjmP5Sp0sQyGuJIHSCpwJx9o3EMnhUViQ8hTEhbEM
	SoebLktdZlly/S7Aq/ZNpb6Bl7WSk=
X-Received: by 2002:a05:6402:24a2:b0:6bc:ab23:6f79 with SMTP id
 4fb4d7f45d1cf-6bcc04e3684mr7846185a12.5.1796723567330; Tue, 08 Dec 2026
 01:52:47 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206205549.1573571-1-zong.carry@gmail.com>
In-Reply-To: <20261206205549.1573571-1-zong.carry@gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 8 Dec 2026 10:52:36 +0100
X-Gm-Features: Aa3M54pm8n8km624u17KtkOTfrnEjx7qiwGZOEXA9giNhsiRo8AulaYpMxq0NJk
Message-ID: <CAOJNxRJMWxNgnkkB4UntyHqQqkn_--cCT2Uj6gKuuNMM7P3LSw@mail.gmail.com>
Subject: Re: [PATCH 0/4] ceph: harden MDS reply and cap handling against
 malformed frames
To: Zong Cao <zong.carry@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Zong,

Thanks for the series.

Base (unpatched) vs. this series:

  case                                            base
                series
  LOOKUP reply, diri snapid mismatch (locked)     WARN inode.c:107 +
BUG inode.c:1834  -EIO, later lookups OK
  LOOKUP reply, diri == uncached target vino      kworker hung in
wait_on_new_inode()  -EIO, later lookups OK
  d_revalidate LOOKUP, uncached diri (unlocked)   WARN fs/inode.c:1987
(iput I_NEW)    only the ceph_get_reply_dir() WARN_ONCE
  LOOKUPNAME reply with is_target = 0             BUG inode.c:1720
                open_by_handle_at() -> ESTALE
  GETVXATTR reply re-tagged as READDIR, num = 1   BUG mds_client.c:513
                -EIO ("mds parse_reply err -5")
  CREATE reply re-tagged as READDIR               -EIO (fails earlier
in dirfrag)      -EIO (op check)
  cap REVOKE without PIN                          BUG caps.c:1561
(__prep_cap)         warning, no crash
  LINK reply target cap without PIN (add_cap)     BUG caps.c:1561
(__prep_cap)         warning, no crash

None of the patched runs showed KASAN, lockdep or hung-task reports, and
umount was clean each time. Patch 2 was only compile-tested on your side,
but the LOOKUPNAME case above does reach the new check at runtime.

I also checked for regressions with no injection:
 - lookups inside .snap after a remount;
 - open_by_handle_at() reconnect of directories, which goes through
   LOOKUPNAME;
 - two kill -9 / restarts of the MDS during a create/mkdir/symlink loop
   (9000/9000 succeeded, no "parse_reply err");
 - two-client fsstress with snapshots.
All passed.

Comments on patches 1 and 3 are inline in my replies to them.

Thanks,
Xiubo
