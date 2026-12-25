Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167328;
	b=sidDT8kmc7SW8YzbEhdywz2ev9zibPbE5+/ABMvEvWMZ8SXfJCzo5FMENNv2v+IIHG1y
	 OTLlSqQMulV3jr2xia5CrlcAz3Dk5J6Tsb+mFxWnKZcF9TyAv4bc6oVPQOT0V9daToC32
	 Rvk6m74MYQLm8WiohafqDHCN6yBPRD6VLx/1nhvA5AgVrktZMbYBx/Y1mIrde8QymV05L
	 BvcRzb2HIevZbFF+Rewj4lG8f0XzKJ8Ud9kUp8LhgwJlqCTqoc4/PIUxsv/suzJ+cCQOp
	 JVHI4xlHyHiLwU4gwIK9rF0zaU14yOAOcxvTZzGjBz3Axa4lSskOZZ4B0nQOQSWv7Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EtPzbVpOqjl+nBvS/+LDWgPNFEjnyuctb1a9szLRF3A=;
	b=SuwPuo8iyGFsGKLkkid4HSA5uMD95QHBAISP60as/shTWjwCWZmqjXOh28k+U6LyX81C
	 YgliwVQoaYnONeNudP+GWFpIpc/3jqeVilMaZOvK1ar1ewuGbJOmZEGuWDb0gLdAQR17o
	 JKskKmI0jhLSOVSNqUhXeIUcV26lodsDbQdo8E5e8EYA3H+7rmCSxCFyvOxD2hPBi335Z
	 BlCTrl566QL2f08xmeYaHN/HH4zFXLjyUUVQrf9wn1E3Fh6atLSwhRFfL5TtOwk7ry+VY
	 ieexvL8Px3FlQTa4uytouRxUdlrm8Cu05xIcBkI8DscAU3vvT4c2h2ltHNdGb7u9Lfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=VJhQYk5q;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCDA606A31A
	for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 02:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFCDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=VJhQYk5q
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso21167675e9.2
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 18:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798167326; x=1798772126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EtPzbVpOqjl+nBvS/+LDWgPNFEjnyuctb1a9szLRF3A=;
        b=VJhQYk5qT84R7eCOI5yRy1ueB5Lt0PYcIOFG8qRyV1wb9bI+V/1GZxVRpPmR0Uoib5
         xzoyZDhNcwfOTgg27npVbJ1CHMK9iwi7g3iepJqDnnK/wXZOYt6IAN069lGELiPhORuc
         4lCbhdm5o7rNOEKVKLwI9GUalO8uhqmZPW15OgtVRR365WGUYPXHi86eM+5k+dvfGMxo
         Bgu+APlZsXyMkmFEXthslK0phl3oT2hZlaX80vrash440ZwzB81rJ6v4pJ2ITnSD32V3
         0A9vw2uqxzQoyG042JWRjzR1SgnfTICnB2wKYs17y4Di7w/TfN2fBN+Pes9C0twZh4x4
         vLlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167326; x=1798772126;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EtPzbVpOqjl+nBvS/+LDWgPNFEjnyuctb1a9szLRF3A=;
        b=2ZCur+q+iNAVdA1O2VE/8Gp2XUciPS9KPcu828T3sOXf88GJt+5+OV4KORY+lyRtiN
         iUZco3EPbzG1d6b8UJBnxYbkAWLhtohSBu0gaxfuDLtJL9dT3cd6qzmx8DG47kNt9MDf
         WbW8M/zXSii3WmtIi4S/o/gJf81A2ti5loKQM4kf573DECWK2U7NDngqM2jHl76Jm4C8
         RAT/Ljor0YJNUmPwfxXGhJSMn9fh2FvWQEu6r1sFEbqbImdwS1bswdunrdh7Z2sExfQp
         1SSoH9NtO5lv89sXtPGvCojmnIvryqzP3Su9YKuY30W4GqplhNjwhJ/0rCkRpOGpz/XE
         FWrA==
X-Gm-Message-State: AB4q+uE1AWYDWxlPhEgmGcTd1y4+eNkulVSGmqdHNzylIIKghohrw7uE
	b6dB1FgDZAwI/S/Ediwl6io56xh7+/ZILrzEq49GVZd+F1cr0dVViEs2jtS0kluCeO04B/9oohI
	NGCEnVKA=
X-Gm-Gg: AZFdTZdaqYgeU8x4+wmjogLctsf35CbSAsqJtU0EsvdSTGvoUdxb2udnEKr3lVLfduT
	hn/Bbcg21HKThgnEch7uTtTftSV0jn7xnTGGJMxlYGsNy4BCVIFFZRa5K05R6lmHkpeXUT9iHRq
	DGS9LQBBfxTmy9Fwpl/HD2IWO2aabVg2TGdHyqvyH7SetDlXC9W2dUtIMk11bh6x90U0YSdvRyp
	gu3x/xCplsbU5YJnlXoOhan+gUQfxkOnt5EsB39mA6JjkGwrw5ugUimwUddEolx3wFShN8L4Icw
	ctjHBlvrPI6Zt4k1h5A6iPhiU8SlDjC26ch1hpwUdIgvhkcluDWmh1WauVan2QFQa9momOVYKSS
	7n0XxNlbK56oxlFerHOsRARGiikBO9nwXaVJPWu8G5eN1qtoRgtUm3taAtWarTNp/ldBUy5rx8T
	JIqLfnZAakgeNcaBsqiBXrDxaA48+DM02v/f9OcGmjm3u6UWkYMT212NCibYjdD0RX0Yt3ynP61
	Et+PLpqXqC8oUDIid3jSmehWe7Yo7q0O3FrWR1b/xUb2qqzLWFmxAjXkb2ITlaSZwW0I0WUK6wn
	k9mGSV4UyW/8MVDY8T/+qtX0fU4pozUiy39ELFv0dim0+uplKzfspX0+jj9Wj+OVUlzGrN8Wpvb
	nG3vE6fdxsbkxRTctS8ILjIl1FibGM8is
X-Received: by 2002:a05:600c:4e45:b0:4bd:c9a2:a608 with SMTP id 5b1f17b1804b1-4bdcf8e4b2dmr180415905e9.32.1798167325971;
        Thu, 24 Dec 2026 18:55:25 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm104206125ad.12.2026.12.24.18.55.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 18:55:25 -0800 (PST)
Message-ID: <76db71cb-f07c-4393-b075-164f642f4c73@clyso.com>
Date: Fri, 25 Dec 2026 03:54:12 +0100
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
Subject: Re: [PATCH] ceph: do not clobber writeback error in ceph_fsync()
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <1798096834.6B2CC7BE.002.4jw0dC023Dz3jxb@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798096834.6B2CC7BE.002.4jw0dC023Dz3jxb@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

On 12/24/26 8:20 AM, Daolong Zhang wrote:
> In ceph_fsync(), file_write_and_wait_range() writes back dirty pages,
> records its return value in 'ret', and advances file->f_wb_err (consuming
> any writeback error such as -ENOSPC or -EIO).
> 
> However, for non-datasync fsync(), ceph_fsync() immediately overwrites
> 'ret' with the return value of ceph_wait_on_async_create(inode). When
> ceph_wait_on_async_create() returns 0 (the common case), the writeback
> error returned by file_write_and_wait_range() is lost, and the final
> file_check_and_advance_wb_err() call also returns 0 because the error
> was already consumed, causing fsync() to silently return 0 (success)
> despite data writeback failure.
> 
> Store the return value of ceph_wait_on_async_create() in 'err' and only
> assign it to 'ret' if 'ret' is not already an error.
> 
> Fixes: 891f3f5a6a06 ("ceph: add infrastructure for waiting for async create to complete")
> Cc: stable@vger.kernel.org
> Link: https://tracker.ceph.com/issues/80704
> Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
> ---
>   fs/ceph/caps.c | 7 +++++--
>   1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
> index 83d98c6d27d5..9eebc8bc0162 100644
> --- a/fs/ceph/caps.c
> +++ b/fs/ceph/caps.c
> @@ -2705,9 +2705,12 @@ int ceph_fsync(struct file *file, loff_t start, loff_t end, int datasync)
>   	if (datasync)
>   		goto out;
>   
> -	ret = ceph_wait_on_async_create(inode);
> -	if (ret)
> +	err = ceph_wait_on_async_create(inode);
> +	if (err) {
> +		if (!ret)
> +			ret = err;
>   		goto out;
> +	}
>   

Thanks for the patch.

This hunk is right.  I tested it on the testing branch with the data
pool over its quota: without the patch fsync() returns 0, with it
-ENOSPC.  It also fixes fsync() of a directory after a failed async
unlink (tested with an injected -EIO reply and async unlink forced on).

But the same function can still lose the error a bit further down:

	if (err < 0)
		ret = err;

If a signal interrupts the wait for the cap flush, -ERESTARTSYS replaces
the writeback error in 'ret'.  That error is already consumed from
f_wb_err, so the restarted fsync() returns 0.

I reproduced this with your patch applied: write(), exceed the quota,
SIGSTOP the MDS, fchmod(), fsync(), then interrupt it with a signal
(SA_RESTART handler, or just SIGSTOP/SIGCONT) and resume the MDS.

This on top of your patch fixes it, fsync() then returns -ENOSPC:

-	if (err < 0)
+	if (err < 0 && !ret)
  		ret = err;

It is an older bug, from f4b97866223b ("ceph: track and report error of
async metadata operation").  Could you fix it too, in a v2 or as a
second patch with its own Fixes: tag?


Thanks,
Xiubo



>   	dirty = try_flush_caps(inode, &flush_tid);
>   	doutc(cl, "dirty caps are %s\n", ceph_cap_string(dirty));

