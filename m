Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028649;
	b=Sh7PYWT3ogKwDFoYFfW2Rrx/XDKkvHnsJ/BCICrQgz7wbmA918ql5IuMJ9p00vVl9uwK
	 vD5siU8U3F72y0K0Y331BzAHDOohus3/rd6uxOlfepwWFjNzE/TtIidypNLeTZ7O0Zdio
	 d9Pnu5N2+JSiXdtQS1OdvfkB37WLgDcNsyGxEtJQ8oietb4EV2VeaZt9QrVFyz2UwRCAO
	 g2kC8mwagKtrsibgSxnmk2U5HvsQ4JDNP+gKoHOE6Yp8SBPNMJFgbxR5Si+UhO1E0Zvxs
	 gGifAd3NeraZi+dzjquGHLPO6BdKiHPpQijywMR2pB9aUhzRqksG1GO5ooT4aJ3gC+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qgmo2zOCGPU+Q467PqEqzXYcec+lF35XWPGwg17QOTY=;
	b=BraH9+bpstTg/S6qM1OPJD24mCI81W1MDbWYOHBV+9o5Jo39BGgE3+nEDYSp/eYIxvZ0
	 v2aEvHhxAej5RZtAapISuFMy8TDSrb7/PCJkJidRVtUYJ/DP7ClEADahl2ETI2YyQ8sww
	 qgLqLjidnG7TYh4bJiRQ5vP3RpkfDnmBCHUfJBq1ZZ5zfLrZ/cdMpLZpXXHs5fuqvOC50
	 imiiAZ0+R6+y/esdxfxgPeEuyTsheNo0RKZnP7+QGDl/4/vnMk0xgn+tEPpUrXpycyek8
	 0zczEd6k2GhdKl9umxmPq958pgha6D5sk+eHvFGz1TWvMWmpxRhm27Eq/8yRrl/yynw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mQCY4yVH;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AB1606A31A
	for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 12:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7AB1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mQCY4yVH
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso16972385e9.0
        for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 04:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798028647; x=1798633447; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qgmo2zOCGPU+Q467PqEqzXYcec+lF35XWPGwg17QOTY=;
        b=mQCY4yVHae9EV6xwhrsSuPidWmKC3AaPm0UrZUWI0TX6iufxLF6BY1vKn8B+irmRwh
         AkB5ID+a8fkDqzGuNlzOa/2w152PNbMluACAfVkEkpyee6NEDzKemBP+d5L7GTQtNOPi
         4iidoKZ++0ZL5SBMIRuYA+v+xfI1elqaDUeRk0Mz32qyp/nTif3CaAtPui3khgEXh7bH
         Lc2tu0WX9xxluBkgdv0Pbl/5f4zGA18tD5Kojr3Mku4sL6/XxNwxk2h93erIykAv0+qL
         XDqbOAWIWQDtvAo9V1xDF3lH2/CGd1BDvfd0t1/t/SuLXY4wDBt3sIhQHDLAx6clLoPz
         oV5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028647; x=1798633447;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qgmo2zOCGPU+Q467PqEqzXYcec+lF35XWPGwg17QOTY=;
        b=jSAUWbzgiFpjg06/dYCr9Dg/9quPch8/yR7DXoAZWX9CmglOz9OXd8zNYNu+Fmu6ZI
         ZVUNgFmkdwnK7eiLghOw8ZACXtzSBgn9IrpUbdS6rzv83tr0BXGKPkGvXLHLrhAyIXCh
         QRP20wQldSylgSZbnS48x11IG4ED/4U2MEWglxqNBeQRN0AIfoeVU76J8k8qPJKJSW7p
         5yVaFo4oQbIVv5bJDlwSGcsQJf95T30hidbNF6Fg2FA03znVVyavwL1CPgJvD7YzTNcl
         vfy+dOUl2YOamah9jsGSScc05W3nBln5AcpqD4e+fIGgaPC8z/BWNy8bxaWJ4+hEWoi8
         buHg==
X-Forwarded-Encrypted: i=1; AL+hErEmPaN8ymhkcjSv9OX6DjJ9AQ6oYxWvPhv601AQCjrWSnTmOLuESsLKzc8M59hBHi8JqncQD+tY2ZZx@vger.kernel.org
X-Gm-Message-State: AB4q+uHlGKUukIcABAmBld7z8yRMu8xkDEHPbahGh/8I09rFdw+cR6k9
	qMJyR19p4R5cxO3LUdOaWkrgfiNfOfqJ5jb5SJUKyknyH9zIiRZ68Pg1dhH3gWn5TDI=
X-Gm-Gg: AZFdTZe/sqR+OoiKco0He/W/ewRH6GJFUhCm38eSfZFuA2DDUD8ae0SmbYoCXLXqAd7
	2soI1vzeKGRW7FdVo+kpsGiwx5ebI2+3tDwDAzUJYmbbpL7lPMVt3WiYHnOn6CviqV5YtSnritl
	Bj+mNJNDODsPWaxGOb1QrFvphEfHDxJtxJag2Ytmz4iTExnp0m0KAUKrHr/aKBQWiyVvqSP7GTO
	r7LfLq3JsMoEdCvGoMq315jaJKk8CH5lLuROAnUYdM1wp8qpnO0v7Zkp2/8LlxaS5Ra+tkfFazG
	+Jwk8Po8s4zfX7KK8n5a4THYpZLDjGQMERnzaWYXd7hTf5EIruzhRUQdEPDF+ETp/T20vcENaGU
	MccIYcDcEJZ73t/KeyUywhH8xsKKATob9B/H1xfDyLfXkcyOWHa0rj1fKW3cybLV9og3gEISFde
	nKjZaZv/PICvpcnPjcNaIb7s+TDZ691TgpKksbq81Clk/TsTwQSKEg6luIfOxHHfIPA68KLVVGF
	sjySb9b/3I+KIhk+eJXygY01i4LZhxRSKsDuzaP6c0K/Iptf3c4VJPy6xlG3YlUd14ZEVqNNzcn
	p5cY00nhZ6MS85VJ7w6mh1yzDJA63UVsdwEyELq0lEPyV5CeDFZwlpwXVSzKfESFZCtz47wZx+x
	vYhWRcSmEVdInjeTbL9Jcz/g9knzOpeBhQGzoYB1rYaeimXnYJsch5fAR0FSlvA4vh//aLLOuei
	Ss+wIsATZj
X-Received: by 2002:a05:600d:650f:10b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bdcf80da83mr68252335e9.0.1798028647249;
        Wed, 23 Dec 2026 04:24:07 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce434e9e5ecsm7598686a12.26.2026.12.23.04.24.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:24:06 -0800 (PST)
Message-ID: <8700a04c-6de5-45d7-861b-ec4636c1ad05@clyso.com>
Date: Wed, 23 Dec 2026 13:24:03 +0100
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
Subject: Re: [PATCH v2] ceph: don't BUG in ceph_dirty_folio() without a head
 snap context
To: Zong Cao <zong.carry@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <20261222023831.3389607-1-zong.carry@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261222023831.3389607-1-zong.carry@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Tue, Dec 22, 2026 at 10:38:31AM +0800, Zong Cao wrote:
 > Move
 > atomic64_inc(&mdsc->dirty_folios) below the snap context check so the
 > early exit does not perturb dirty_folios or delay umount.

Hi Zong,

Thanks for the v2.  I tested it on testing (52117d176e39, fs/ceph and
net/ceph built for a KASAN + lockdep kernel), holding the OSD that
serves the O_DIRECT read until writeback of the mapping is done, so
that the race is hit on every run:

  - testing hits the BUG_ON() with both a sync and an AIO read; with the
    patch both complete, with the warning instead.
  - fdatasync(), msync() and syncfs() return -EIO, fsync() returns 0,
    and -EIO too with my writeback series on top.
  - umount takes 0.3s.  With the increment left where it was, it takes
    62s, so moving it is needed.

 > On this fallback path, the newly written data is not written back to the
 > OSD; the folio stays uptodate and clean in the page cache with the new
 > data, so local reads on this client continue to see it until it is
 > reclaimed.

One nit: that holds only until the folio is dirtied again.  A later
1-byte write() to the first page sent that whole page out, with the
"dropped" data in it, while the other 15 pages stayed old on the OSD.
Maybe "is not written back to the OSD unless the folio is dirtied
again".  No need for a v3 just for this.

 > +	} else {
 > +		/*
 > +		 * A pinned folio can be redirtied after writeback or cap flush
 > +		 * dropped the last reference to i_head_snapc.  Without a snap

Not for this patch: a plain buffered write gets here as well when the
realm's cached_context is NULL, after build_snap_context() failed to
allocate.  It then no longer hits the BUG_ON(), but the next fsync()
oopses on the NULL i_head_snapc in __prep_cap().  That is the separate
bug I mentioned for v1, and I'll send the fix for it on its own.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
