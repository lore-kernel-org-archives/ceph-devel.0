Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117257;
	b=C7SJu2NzT6Ag7iAOC/iUkC/mWbJ/hcbW1P3wt4qyO9s2PzQZup4MTo7R9B6o6N8JrHmP
	 Nf+sl+QFP9k06XRteUCqQC7m+hGzG4pr6RNW74HcZC41UkTkHoRlEb4Vvj0uEFqt0xmrn
	 3QdmP5rk5VXkG3868/0bdOrN9Hza4Zamp1LqfD2mucvqUuk5G28maqQzxRPKBS2NrLmY/
	 J00TONRSz6DkTANRg2i+XNEUfw90fXo8KE2b7WXtr0azVc96BEEYlEGHT0eoPnVlwzKbL
	 WycRRgAtm7gBLzl/jYIVmWlvPWNV8kv7ZmJgLOPkzrwiZ6s9aXbXxGRjfdyGrjj77cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=i2r4COp+WYeEx9iARQVXNxKUsmtqlSI918BMqI8SuP4=;
	b=aUUWzm5Tg9U7+HBPio4hZ07ZThzFZCjSE9GGSNOVGDj559ITLnJsq1zAnXMFypWdqqNZ
	 COZMtXn25E/xi+9Igq1429f+20pXwB4QcIyNC1U0Fs9SlG3v8GCMmoqqMlp3HH/DcipuW
	 I8Qd/2dDKfz7Pjpnw2a08qV5vBpkjhZA/69aQWZKeFz6IvHcwoTdqL8LYTf6aG/ahXD59
	 DMfxIyPv1xkFwDrF4uWzs1kvRMWUsPxZu+ph0/17EcozoGmLPVrSLVfxIucNa1re4LAbU
	 sxpQqKkhu/WWHa09VmoQY5Z5S/TX/twDATVRbU9S9gmAOrIzRUKsW0wuOn8YwcZ26Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=XwfJGArv;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED15606A321
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 13:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED15606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=XwfJGArv
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so26134235e9.1
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 05:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798117256; x=1798722056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2r4COp+WYeEx9iARQVXNxKUsmtqlSI918BMqI8SuP4=;
        b=XwfJGArvgU/qFs0u2/QLjEwxgdeHYCpD6R9XSfAvoS9DtCNb/33Z6VUngdWvXwtAwH
         sEWkvIAiiVo2NUXSMve/+impbNYJk3z8VFaBTScEvtBwbe5mp4RPO+AmxtN6rF2dlZiy
         M7HZd1U+RpiauYCle2kWh3S6w+/IExTqkixuOFuWU7tlPKRnVr/Si+LeE5Mj7dkR3hkK
         xO9LewmagvMjLokehc7UfCZN9NOgVdRii5rrPaAWjMirS+k/6FwpRGNreBW5fKjvwjSq
         EtqZtn3EEqZ/RLFmDRgWhcMOOJvc9bLz/NHZqB8V8JxhXXxgFk5QE8T+jLDLqjAR+4oW
         QS4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117256; x=1798722056;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i2r4COp+WYeEx9iARQVXNxKUsmtqlSI918BMqI8SuP4=;
        b=vP8PPlH8C6H7L4OvwBoJlaCgSorzQz6wifiPakNwVGT1PHDpZtjlwIiZVZc/jeq8Aa
         3dKu9k3NBy0Dr+KdMAk7ypbR3l4VoeBCrLIgEJRvHpXp8+j6d9K62i+LL+suwPb5c5SI
         zFJDZ5/9V2w/hOpsG9vBQ3tpmvFppqkb1ve/h7TfERMRRdeKFsG3gQYDvn0TiRLQwMMs
         IdoWXjUQTj2DPUkGat9u1Kanht2jELK5mla5nYvDTVA54bMhRlP1zR/7MQcQWxNfkrc5
         tgaEdEPF23SQ2OTEQMZzGulEe5/B2gjnDbK4pYJtedpFAERIEJoL3l10xjY6rzU3iZ5N
         fizg==
X-Forwarded-Encrypted: i=1; AL+hErGyGuM0FNAoOCyS8Y0WzAK0T2/60njHwX6sh2VqykfDYGX7UtcMM+1CPN4EGuImiI2UJCE01Z7qCcwa@vger.kernel.org
X-Gm-Message-State: AB4q+uHC9EOi9KNt9F348kYtjXSctHFXrinM5Ggn7eCgkxlpzBXElkF/
	hpZL7ASwocNN9mloOcIAVoPdZwRx1RUai11u8/1Hzq/FqULl0z98ad680EUAse2MBlA=
X-Gm-Gg: AZFdTZejCagDkHTAE1xWfg9KV41TeFxMgEy4nClTCw5bBiUSNbW8LTSWsXqUMKzjfEg
	5IC6LIAkNdMj46EO2ee399ruQeP0f39PV9aqN1UH5We+Z/uFqXT2NG97PtPpdsTnWf8J+M8/mwr
	ptRjFYLWwgNYCTxhGYoichdk+lQKjgpNo2fVXzqcB53TshikrpITV9YHSAr4ykj4DZx1LurG/5/
	sXvrvbkhmyXwyqTdf2DArBigdCU/M2KGUOKoYyNb6cw0lnvNunDcF4eBb3nIAFsItK8frA/MXjF
	QLudWxosiWzui1W01+u9V5uicOWurT2C5xSigYJ/4QA+yK3F1nensVoKxISK5gDcQg2n8GwcT2x
	PgV88eJjqwSQdj9OVU7PWVH6PLY3+8hpsRK1gnWrBDRVIrkCQ3pOVCUIHw8aiHZM/oBflE1xFKI
	FFlwnUtXD9dCRLiw+c0w01lKekagBgyz/zB1d0r12uu+1FwBAkmmar9QfIqMqO1UJ2hpMXOLD1G
	SVLLsMAyaviBtDipUMMJrK7CnHhc/23SwOJ6WH25LqVjwk1LThOWd44vAs6YFTeHF9p4eBxdkr1
	GnMKzaLDfnCVAm1NFTlcBtAoslL+yNB9sHLSBmKPoFvNGnDKRcXAkCzXtjrSJe9VC2RY4FX6m0w
	Tp2C0V4mqVsqdQY1ijhVezhfqsXIRFeWrDLtciMbxYjUzz5MCKwvAaJy6qx2eyWGtfB0jxTivza
	Hx/Jl5Bbw=
X-Received: by 2002:a05:600c:698e:b0:4bd:c0ee:2045 with SMTP id 5b1f17b1804b1-4bdcf8c7015mr166305665e9.34.1798117255721;
        Thu, 24 Dec 2026 05:00:55 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4107747a91.9.2026.12.24.05.00.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:00:54 -0800 (PST)
Message-ID: <ff6612ce-15ff-4d3a-bd1b-4a9a59d0a8fb@clyso.com>
Date: Thu, 24 Dec 2026 14:00:51 +0100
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
Subject: Re: [PATCH 2/3] ceph: clamp the MDS result in ceph_async_unlink_cb()
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261221134958.810317-1-max.kellermann@ionos.com>
 <20261221134958.810317-3-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221134958.810317-3-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

On 12/21/26 2:49 PM, Max Kellermann wrote:
> ceph_async_unlink_cb() passes the server-controlled head->result to
> mapping_set_error() without a range check; values outside the errno
> range trigger the WARN in errseq_set().  Use ceph_mdsc_reply_result()
> like ceph_mdsc_wait_request() does.
> 
> Fixes: 2ccb45462aea ("ceph: perform asynchronous unlink if we have sufficient caps")
> Cc: stable@vger.kernel.org
> Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> ---
>   fs/ceph/dir.c | 3 +--
>   1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
> index 232e9089543a..860c98e46bc7 100644
> --- a/fs/ceph/dir.c
> +++ b/fs/ceph/dir.c
> @@ -1268,8 +1268,7 @@ static void ceph_async_unlink_cb(struct ceph_mds_client *mdsc,
>   	struct ceph_fs_client *fsc = ceph_sb_to_fs_client(dentry->d_sb);
>   	struct ceph_client *cl = fsc->client;
>   	struct ceph_dentry_info *di = ceph_dentry(dentry);
> -	int result = req->r_err ? req->r_err :
> -			le32_to_cpu(req->r_reply_info.head->result);
> +	int result = req->r_err ? req->r_err : ceph_mdsc_reply_result(req);
>   
>   	if (!test_bit(CEPH_DENTRY_ASYNC_UNLINK_BIT, &di->flags))
>   		pr_warn_client(cl,


Tested with a forged async unlink reply result (5307392, -1000000):
without the series errseq_set() WARNs and fdatasync() of the parent
returns 0; with it there is no WARN and fdatasync() returns EIO.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
