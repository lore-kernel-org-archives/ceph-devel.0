Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923409;
	b=Z/UYWdXNF9qKcdN1Y5Z62wuae0zQrWJZxh3ugWIMozJOtjZEryzaORylA40wh7Tn/Vzm
	 8VAdO4e8aihNFQHtOmMRap6zArlwRb5wCexpuQJSmySKYlwXKzxCyPse7JdJ6lSWlNH3U
	 UDb9dWRw4ZzW3449YY9aIASQBsFUQt8MYaXcx1L6lA2XhSipbnZA5NwDay0nnlRW5/bxl
	 sO3OBMhmuzfNGgj4SOApgDn1Dv+5x1Vssbr6G5FW3oqFtOU2hZKFw7QomWZX6mmiNoUZP
	 6QCNkeUDIjGLmAnDQC5xdeCqB4a4xodkYbxIzSZJWUCbBAaUl79Aw8EgilP8+g97gsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=csLZI2yY4zqemnJRIEzhxgzz4vv3g35BCa0l7PejZMk=;
	b=ip4nD1IihLP7UIDcxcNNhG0HXexyitBcexHeDxj3tACPAVIHDi7G1N+ThR04YyWQR5M3
	 9Jz7B6bhQmgHxzocOmPYH60DRZD2+4Gfqqi9t6J05gpYvb6+hFkS9VVLhLaVmSXbyWFa8
	 mPPY4vM7Tb6C7A1scm6nZjEBl79brQgwCMLkuv2w5bRzlZYyiS5Sv3huBqONDGzdjxP/V
	 D//BYq8nY5yXJLSCCp9nNYjIfuNJWzPfYIJ4mcqxCOYg4W7YigJPktlJldM+5DmS44c4G
	 gc2fqgV0rv7wrEBhO048j3a12dZRfXSZ6yXxFahmT1CX8OPBMzMUp2yKRoqj8wIOeJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ZAP+Be64;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3263606A31A
	for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 07:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3263606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ZAP+Be64
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso3310475e9.0
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 23:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797923407; x=1798528207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=csLZI2yY4zqemnJRIEzhxgzz4vv3g35BCa0l7PejZMk=;
        b=ZAP+Be64Ts+YMlunZXAtP2ZzlCBMSTxwQF9KqGwPY05Pi5wi/VcR8WLk8GM2jXyJ5X
         MsEpZ+77mjITzMXiv03SPYroy+sLhlQ2M+veFh2y1QPDwUn9l5BL4w9bfM5Xlmr/jfr/
         5nID2y3Y67FlW/XU/kDNUHtMli4UIawQ/WzEKQpQHBcLNBYJKWp4HZm/QeX2nPcPyg68
         4vAEoGNMCEXtIYTU8Gwu97lLLgcPNrdJ5Yl6BwzByeOFUk6N/+s3qsJl94rs6MdbRAPH
         u+5N/lHpaFiyOfC9Uc+QdA7guOwZXV42G+//56XcAKOba722bdPZvMvvI/P2O6zKX6x8
         EEcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923407; x=1798528207;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csLZI2yY4zqemnJRIEzhxgzz4vv3g35BCa0l7PejZMk=;
        b=u7QwFKLqY67jWkDun+fNAUeNB1OSZSs1y9XBL7QX+4AYBa+zSBtLSvKFbmNGSXgo49
         QWNkTUoSNOpmJA09EzXLv2YRV8LUjJ3Xg89c9OrwoZoKRd+x/Y4c6y3wYqOgmog5Hr2c
         mOUrko/fSP5X66v7bNZXZ+J9r3eUy8ZYjRsqSTMVRCl16s63bQS60/MyHgp+RtFbnfJP
         Lv/QZi9taV8kDf1lyEz/YVzsMemaUl9Fgrn6Dn3dUTfw+JCePkmBGHzZAJV9runvlCSx
         5mvb8cfOd+FmFe99wzW9orFdTaCTbQ0bw9E8mYkMblJ2TGbK3HJKzcKERQkW7ky77JKo
         zJJg==
X-Forwarded-Encrypted: i=1; AL+hErFfpKrsKiZ/PdmZ/vFehQ9bsAVcSjTviJf3A6rS9LOWn09mDN+1vTEJHseZgnER79aS1opApQp5IbZC@vger.kernel.org
X-Gm-Message-State: AB4q+uE364jX5qEiZ2eskizzgcp7NowDhMvbP1UBGKFSQOzqAvwU+hPW
	xN5WVh2/i7FPhnOnEySw0sHfs0MKND2Tfh5cWRuz8qxkODLMKUNIXjVE8bNWSQnn/eY=
X-Gm-Gg: AZFdTZfbMms6Fm4ovtsl9/QAfN7CxDVkKVMPakSQ3cow3QhwmkdMFQsu4mYqFl3Np+7
	+rME+T70I4+pPxvEV3hli/HQCj3JAOkc2cI0r3xd1A3ZLbuWf3wtBnFffZSpTNXfAUwmNEWS8jR
	3h+2isilfYceS4Bjan/76CYbzDA4Mw8DbGhNDdPhX8U6me92X/O6o+O5kh5X5Wp7spfFA6spW5Z
	sg2JSW096W699YOpSuI7qkkIRbS+cif8dgnBC6Y6pHS43w5ieEQOEt36vzpLwTsLS8kfLyBcegN
	CHKWJoYKTbF18PFmHZBXdKyDV5/0QqFhboiISVzegM6ccTHDDW3SlUP6BuqeUh4boUdOx0cfKEj
	5e4Ucrz9HeZQB50ahs6FSjNK86057fuGdxe+cidZEiHIgzCabuWkhQQYn/U2VYEIF1cRsZ70jMm
	SJ34MIqf2feGGiF/YQfwzOG5MiknzuRpjkRMjDfQK7Cpn6arQv1+CiXeUI/sem5y5TbF/UxJMjY
	ih7Uf1KzTA3VSB5jdDLFYk9Hl+rQ1PqSFrpQmrQaeYMPp2nAAMVvRHtf6jjrEykbvSOPE/jwjOh
	Okm2MTjjk3CBhC30d9QOPnyjB1W7Dw8ABzqQi1w3Xxhc0RISM2BNdeOp2fbG0vgcqAM1lmxQOqe
	8hKcZXg6ZWxmuP1PuzSJnpOavXP9oRTO43Ls34SvAszCU7SPkdG6v6URmC7Qi9WwXOBjjTM9MSA
	mL1dV9bDPNVu2iSdc0BvyN2Nv4CQH6
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bdcf8bd559mr19187585e9.6.1797923406611;
        Mon, 21 Dec 2026 23:10:06 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212433sm61553455ad.15.2026.12.21.23.10.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 23:10:05 -0800 (PST)
Message-ID: <77264e8c-c1fa-49ed-b005-90afb2065ec8@clyso.com>
Date: Tue, 22 Dec 2026 08:09:58 +0100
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
Subject: Re: [PATCH v2 12/30] libceph: follow pool migrations
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
 <20261221-libceph-ec-direct-reads-pool-migration-v2-12-4de0cb4bf3e1@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221-libceph-ec-direct-reads-pool-migration-v2-12-4de0cb4bf3e1@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Mon, Dec 21, 2026 at 04:35:10PM +0000, Alex Ainscow wrote:
 > +	checked_pool = t->target_oloc.pool;
 > +	if (force_resend && is_write)
 > +		t->ask_source = true;
 > +	if (calc_migration_target(osdc, t, &pi,
 > +				  force_resend || t->ask_source)) {

Hi Alex,

With this, a watch no longer follows a pool migration; v1 did.

calc_target() also runs on lreq->t, and a watch has
CEPH_OSD_FLAG_WRITE, so the first force resend epoch of the migration
sets lreq->t.ask_source.  Nothing clears it: the clearing that patch
13 adds in collect_migrated_requests() is for the request's copy of
the target only.  From then on recalc_linger_target() always gives the
source, also in the loop that patch 15 adds to
handle_migration_redirect(), and after the migration has finished.

I mapped 6 rbd images from a replicated pool, migrated that pool to
another replicated one and waited until the migration was over (two
runs with v2 and with the fix below, one with v1).  Pool 16 is the
source stub here, 17 the target:

   LINGER REQUESTS (v2)
   osd3  16.dc4edf76  16.6  [3,5,0]/3  rbd_header.12c83c4524fe  WC/0
   ...

- v2: all 6 watches stay on the source.  Each ping goes to the source
   and is redirected: 24 pings and 24 redirects in 20 seconds, on an
   idle client.  When the primary of a header's PG in the target is
   marked down, the watch isn't reconnected, as it is linked to another
   OSD, and rbd gets a watch error:

     rbd: rbd0: encountered watch error: -110

   1 image in the first run, 2 in the second.  The same before the
   migration only reconnects the watches, without an error.
- v1 (rebased onto testing): the watches move to the target, no ping
   is redirected, and marking the primary down gives no watch error.

This fixes it for me: a linger request doesn't keep ->ask_source, so
that it is targeted as in v1 (and as in Objecter, where force_resend
lasts for one _calc_target() only):

@@ static void linger_submit(struct ceph_osd_linger_request *lreq)
  	linger_register(lreq);

  	calc_target(osdc, &lreq->t, false);
+	lreq->t.ask_source = false;
  	osd = lookup_create_osd(osdc, lreq->t.osd, true);
  	link_linger(osd, lreq);

@@ recalc_linger_target(struct ceph_osd_linger_request *lreq)
  	enum calc_target_result ct_res;

  	ct_res = calc_target(osdc, &lreq->t, true);
+	/* a watch follows the migration, it has nothing to ask the source */
+	lreq->t.ask_source = false;
  	if (ct_res == CALC_TARGET_NEED_RESEND) {
  		struct ceph_osd *osd;

With it all 6 watches are on the target after the migration, no ping
is redirected and marking the primary down gives no watch error, in
both runs.

(While a migration runs, rbd now and then gets a -107 watch error and
registers the watch again.  I saw that with v1, v2 and the fix alike,
so it is not part of this.)

Thanks,
Xiubo
