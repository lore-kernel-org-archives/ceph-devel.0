Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796723338;
	b=VSv1VnLyYqiBvKE1ONk4MswEgINrCZxSBA2RaDW9coChS473VkDwasZwsoElcLaVa3n1
	 wy5+rpGUWrdpO3qsOMiKfANaCDFQjwn12j11c//nEMX5MFRf9bZnDB3RYyJJ2pXtwDYRk
	 F8vNpTeT+ZzVET0ZVobyVKWBLiETLAV+J+cd0NXCh548TZlaD9Axhq+unbKxdRn32GRGP
	 LAMdNkAijaAZsrPuyjdDiDT26UdGzJPilv2aKukEEO+S4X7GjTXvXlz0AznHJsHYLtRi/
	 j8CJxD4zxp75xBSTMe/X+JHYjegrVIdwM7bK4Z4zYwvrj35+u8qloe0fIXYANyIJKng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bGT2cAGQ9jXl70DwN2w+TwuBwOBhVKE+e/vK7fglGAo=;
	b=l8UYVy/9+VyjqZhdiaQqiHkvLBzdsjegDmmlReVP4r9Nya96LIh5IfMNkvza0+3lLCHk
	 V6MJDR6T8fEF4JLa+AqQpW57mXiUfrQtKzheF6asle288TvFLcwqn2Z2wmQJw5cmQb++2
	 NbfJFrLsjEtuGvk44aUF8zz4fAmajkJ8lkr8yByVlCRJrjomDeOBvEiVsELhILy53+vi3
	 wfQxbjPLEDW8ggH8C17bebaje3M/A+i9NqiiQ8dcvuZVt92L1ZdI6vu/ZyAZXtuOyRBDO
	 ELZx/AqOcEhG9B+RBwJTg62Kn1cRPcRpqtTtxnxoJgnkJcgP7TXS60ppM4rRzFVMLew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="YmdiFw/R";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ACBD606A31D
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 09:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ACBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=YmdiFw/R
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso5397641a12.3
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 01:48:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796723335; cv=none;
        d=google.com; s=arc-20260327;
        b=VEeYcLhP77lqRuC7xZ7Qdg9CXY8yk4vzD+dUTVrY2nlYfhp9SgAz+FfGOo/nlMVu2b
         SoeGY7itvT8+ZnnT96a4IQCxO5pnV89Z/JUL0CFFbK9AyvqskavNoQwLTYAUyM6UwyTE
         Kc6b4tDzAgM4JTpVy5z2Gc6pRktrMW3dp0TJpgBGMO7JpNQxLZef+GcZbzrMl5o+Ooyb
         0TC2T2BrmVAO4j01VjuOS4gmnnTuKz9E7FfWFXmT8dDe40HWc066HfJSKhy6co+NRanj
         d8eXPsbJgJVSkZInlbUAgcTrHRDab0qqhcZKeM2LeXbA4Sz4mNJBMJIVS3IqtllhNzLv
         viRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bGT2cAGQ9jXl70DwN2w+TwuBwOBhVKE+e/vK7fglGAo=;
        fh=HiZkof7fbbBp9EU70TET4uF4ls0h4WB8uYFZIZAhEGA=;
        b=T0mqrjylWo5FSxYd2+rNIKcRp9bMG67u8zSdlIMrwSFPohOhq0+Su0csIIZzkfMmmL
         OMJ+Mxg/wFLrztlteh/JAmkg6jJWQcOQcKASsU+PoXrs5vvlmmo86lOam4KiRQr/RmUc
         KPq8lPl6BJSdO4PYQtlQsOGWg5r2ZH67WiMNi5VpXUjdhr3iIr2OkqyOtT/vqSb2YX+e
         zZ8qycASjFBgcCVYHH/pK/Q4JchwJlDkdcae/Qv/5keWdRDt5sVoAAoxiqPvDH0JHrrt
         7ADfgrrgII8K1Ju772/6VISDDb0OQE4PEt34REVriIE25OMI6WPfJKeC9R9Ky8EaPfaf
         dYaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796723335; x=1797328135; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bGT2cAGQ9jXl70DwN2w+TwuBwOBhVKE+e/vK7fglGAo=;
        b=YmdiFw/RVYweuf7JyKvWn6MHCvBs1+uvCDW/SHMDCdvH4OMzfhTwSpVSUeqQn2txqx
         JnqGzAamYVZySA+Bs9YBZGp4vX8FG7GuHi5V57WwIWeDBd/FSQglf5S57LmZ7gnhycm/
         HTDmwbQ+QkA9oSsZ8B/7kTkk7ZRINwTeQZXayJ2epz/XeBYflVa2ElEpLqKbCvffgwYo
         B7fKqNIBxReisXRDTH7GniWfK05ZxH1yOtQXhuiHLIa4vRB9jXQgyubdM0lyNXrsKMDK
         yOPH1hf9ViHo+J7BkTOJcsXKq4WbKx8EV/AjV+BEn7K2Cr4I70/9OTsWL8gMhKEwJ+Tg
         jDsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723335; x=1797328135;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bGT2cAGQ9jXl70DwN2w+TwuBwOBhVKE+e/vK7fglGAo=;
        b=kRu4/8iTpUYsqcR29yuw92Zfk6xjIv1T56/qytkBBaIiq4rrLb6apODL/Jsd/wra/w
         vqyT66mY6AK1eE3+g/B74ohIUJdNMNLvLudEfinPVLjI1Uu+A/yRo3ICmpTrsWKXbn9x
         ir5vJfEMfR1az42GHy6sjHhQEgqwBpMwVNp+qvBypZCiWoRMiuCey0kptwewmG9jbySo
         J5/X0Rqwb8YXTKKcddn1sq9EG7L6otdpdLGfg9JIaakmttWFznFYXesPPWT10mkvanDr
         Y1bfPiORxd0FvhGbm4QyBOjvzbT5kz49I74QMrmqkV8PX3PgeEOUbvI5EFmxZH9XYYrP
         WqHw==
X-Forwarded-Encrypted: i=1; AL+hErEAxoDDs/o2m/NOrZcsJd/M8gKaXrx5WChW8hdcD9prQf/uUCIfE8ogizBbFaYXCkRqwG+7s6rs1x9x@vger.kernel.org
X-Gm-Message-State: AB4q+uGpuVARR03iKmJsclxHRE8uE0p92zxJYlauqLeeRE1tbu5LOr5k
	JK4pkDb9ZI7M+OGmlOlfZ5Ty1w6/mmzS0cL3yf7eHVCCqDSmtQkGb94ETkoEbRkGvkh18ieEJLM
	/bV3kGAnROFhqzKepsydQ/kv//ngTuwA9j+XzUFn08g==
X-Gm-Gg: AZFdTZe3TSyRuwxFwEL5XBRUFqaxzyA8u6ms72F2+0xhEn97dr5DnQ7xO13AkMZjUXH
	sOB28onswCJlytJJJo7tBL6LYlQdOAXOzTq7otmnE1fnhpwXBFRdR5bustSu6anYdpSYw4Mq6Z0
	B2BtpVXUkNvOp2VE/5NtAcc6RA2/YOnLiGQb94Evhb9eK0qoy9iufSL6jqYimN+IHPtwMtEuvpk
	NRbh3MUKh8UhcIhPMUO5hWzfc9LGu5bW5+O1rPeR88zqEMIsSwSqszRGrhXExndUBOYsjslE/9j
	Xt21u01MeV7NiiqgbSplNE/fTHOFEsPsk9HKvdZQjjTCZ3qyPcDB+E6dB3CQ1l2WRTi3xTw76Jo
	zsstYaWbouLgUQNYL33eMsAozMtqhwcIBXFehicIl40vxO1/bvwmUY29RXIfextbqsSLbKtkZtA
	+h+J7m1CW7y+TGXwssPea0q0WNesg=
X-Received: by 2002:a05:6402:11cd:b0:6bb:778:b47 with SMTP id
 4fb4d7f45d1cf-6bcc0c2a462mr6768375a12.11.1796723335491; Tue, 08 Dec 2026
 01:48:55 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206205549.1573571-1-zong.carry@gmail.com> <20261206205549.1573571-2-zong.carry@gmail.com>
In-Reply-To: <20261206205549.1573571-2-zong.carry@gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 8 Dec 2026 10:48:44 +0100
X-Gm-Features: Aa3M54q_0vKgCDSCmam8H2TUM_OJ3r6tRnOdOjEal56KIXjlqZjvyr2KlGbGzg8
Message-ID: <CAOJNxRKCrSLCRn4wD8ZPuncLxZT=vr_hKMojCbZR=251O4Yo_A@mail.gmail.com>
Subject: Re: [PATCH 1/4] ceph: reject mismatched parent dir and unlock new
 reply dir inodes
To: Zong Cao <zong.carry@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -1683,6 +1683,28 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
> +                     if (unlikely(req->r_parent &&
> +                                  test_bit(CEPH_MDS_R_PARENT_LOCKED,
> +                                           &req->r_req_flags) &&
> +                                  !test_bit(CEPH_MDS_R_ABORTED,
> +                                            &req->r_req_flags) &&
> +                                  !ceph_vino_matches_parent(req->r_parent,
> +                                                            dvino))) {
> +                             err = -EIO;
> +                             goto done;
> +                     }
[...]
> -             BUG_ON(ceph_ino(dir) != dvino.ino);
> -             BUG_ON(ceph_snap(dir) != dvino.snap);
> +             if (unlikely(ceph_ino(dir) != dvino.ino ||
> +                          ceph_snap(dir) != dvino.snap)) {
> +                     err = -EIO;
> +                     goto done;
> +             }

With the early check above, this second check can no longer be reached.
The "lookup link rename" block is also only entered with PARENT_LOCKED
set and ABORTED clear, dir there is req->r_parent, and diri.in is always
set when is_dentry is. Keeping it as defence in depth is fine, but please
say so in the changelog. Otherwise it reads as a separate reachable
BUG_ON fix.

Related, in ceph_get_reply_dir() (not changed by this patch):

        WARN_ONCE(1, "ceph: reply dir mismatch (parent valid %llx.%llx
reply %llx.%llx)\n",
                  ceph_ino(parent), ceph_snap(parent), vino.ino, vino.snap);

A malicious MDS can still reach this on requests without PARENT_LOCKED,
e.g. the LOOKUP sent by ceph_d_revalidate(). With the series applied I
still get this WARNING when I rewrite the diri ino in such a reply, so
with panic_on_warn it is still a crash. It comes from bec324f33d1e, not
from this series. Since the series is about hostile MDS replies, it may
be worth turning it into a ratelimited pr_warn_client(), here or in a
follow-up.
