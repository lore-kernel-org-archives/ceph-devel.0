Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797606209;
	b=UyLZUcPnkqG5CQ/BJmSqlIpAig3ij3nocd4SWT+RPvI1r/jzF0tQc5vLbghQY15bfT9j
	 PRWQXKH2BIWazFQkXw9uUwRxw/Xk+xxYDN4hotigO5y7eavYQgNVZ2UCnPLLULM2rYYgh
	 5EAu6yExJVo9M6ZpY+BHXjVxhagsxlAyX6eEN9K0yZtfckPpTMXCdXk/c1Asfw4OiJ6hL
	 J+5XTiYPl8T4OL+ZgsolGRSGeUd5ilidb7EtVkhbRb4sOafFiWMF7/8ihL1TEd3X/LQpx
	 FPOxBH1xc/zPXniITwbaZmhUldRpEv08M2qqLTA26bWa+xFtCr9gSuOLmjDvK1nmZsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+ze5WWw586yeH0K3bKVcycnyzoy6lXjM++ubutujdZM=;
	b=G8tUpxS3ygMrgvcv7d0HKUTKIC+OvhCGkk6rjFqtRvTi7JXpKjjsWpvsDgrNlw2KvzyV
	 FwvzyGCPoG5AlQn4/4YTtN2OgZaThCi2ZbIVit2p7o2ih7qftKkPD3Aznke4FGYnH7DEP
	 rW3UqNYubtK7vhrTefuZq7ImBW8VdsmTz4o1AB0qRI4Emyp9ls66K7s9qXosBNDxGj0Pa
	 Mp9G1VwJVGWzP8Ri3qidWSic+0ATyDfKNvDXotDhiwW3EMv+q1fiBGv281xFaFgSIxf5y
	 I74zLiuR8SVMVey6LrPvJ7IFDSqXiNM9clFQKQ1GmBSBgn0F4dKqWFmJO7dCB5mzGng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=JLOxrCNb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E739606A32D
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 15:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E739606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=JLOxrCNb
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so2572369a12.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 07:03:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797606207; cv=none;
        d=google.com; s=arc-20260327;
        b=h8XWTZU9D7dS5byQ9/Oawr/ClNrcmx3b/doqIh8z2hWEujjhvYlVP0Ik1ktR+M2Ka3
         Octhi6uYT5iBFe2p1GgYn4JFV8ERR3rZuRTbWoK5FuykBexJwLuWZx31oTvv2442KsWb
         NopdcnWp9QMHipCcDJJeHjN53Tdk8oELJ58ics7mSOmqOrOGTDOrgvdysJVfRh3u5wV+
         dOQ1poJfVmxwCCMCuQOFRvn+vLRpH6zAN+gxB+YkHiZzTepxFjYQBaVEmW9DH6RR1Em5
         4uHaoZgKD6nKOtH4s08ixQAxmzMO48VK9sfhc8SjfEK9qD3SQ9gHaQz2zCftL9/h63ix
         dhjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+ze5WWw586yeH0K3bKVcycnyzoy6lXjM++ubutujdZM=;
        fh=JSIqI6ewW7Xw3OuyBYL8UBN4s3F248+o8Eu04Ymmswo=;
        b=VCDmi1aoOxwOwT6LOYjFRpdzssJT3kvCcih1slUizU4qsB2dXaZbniHf2Gd7d6gB7F
         i8pqkgp5+JfjszWcnBH25jKHYcjG1GT5tUXnMotg3kIAwziUNFjOhU1BesAZ80PgHSIH
         ireijYPsfJOL5u1Y1kESbW9R5SfR4X/W9kpviTe3gWst6NVTp5iKbBw35CPXuvqwZ+Jy
         rVCwvdcI9sFgiZm9rh8GpcU7D4mAKt1g7xPzUr8QrPTmao10uMDGIDr/Od50ZPBByyKQ
         X0EEtK8tfn1gneS+ScxNHPUkIyC2RXJcHL7TETWC5tY1rnx3GgsxqMv3aDhskZEl5FJy
         TmIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797606207; x=1798211007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ze5WWw586yeH0K3bKVcycnyzoy6lXjM++ubutujdZM=;
        b=JLOxrCNbuPQWZX5wNNNdWdlizdGeeJ6D/TO6jYYZ1jxePxZnLZfTVdcwbxCuhVpVmd
         +8YEGJ9dXbMedO4wH/ogmN123gqsJWZH6feUehbZu7rvjU85kJD4PRSl7Pk+hTrGZNxl
         +ksvei9pgc0Gqz3fq+gDcZvwiRmTTo8NpqIwlka+tVBoLXm+OYjIPVthoGFulhDPhov9
         VarW1T2k5uJYi8aSJ2GX12RjIYlys2CN3mYVWBIZZf7oRSfHH+GhYUgOt/aRd5YvnAoZ
         57uXaoc9nSjGSxVUyagdTKQHy3AXaEup7H3z1gPHlKaE/EidOQYYvedHSG2cmvX99ZC4
         WMgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606207; x=1798211007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ze5WWw586yeH0K3bKVcycnyzoy6lXjM++ubutujdZM=;
        b=EBc5tbYiIAJncCwzszOVHr7uoOuF9t3ZS/BmQ+K/AIeaIwtBZFR2B2mx1o7YmjuKUW
         3CM03CirHV+8SGtsvANZKle4xiLw9LRZCIzSQyTZMSEzrEs48PgW09rSYADUTaMX0/Os
         7SHpHt6mBXuHQdvhHBLKqZJJn43va00u4+PudMDXkVRNoucwAkRJl2jZalhsATRhuRek
         LarDohgIs2HREdgMGG4oUOO8PSlZ7aRNZyfhzYBLthOeQFNc4iLYehXi3sm6jDJWIig0
         HfeXhOFVWIdCZBjpPvUa1UhdfX5lZgREtE/9LKyPN70HuTJLlUbCjr8Gkpa4/6MhDJqc
         d2Vw==
X-Forwarded-Encrypted: i=1; AL+hErHSQ30FKNG70jp71SELtDa+txvP1z6o/U5XAePghE4PMnYCOsOuHOhFEyHfIsnL3gvWNeQPSs2H5Las@vger.kernel.org
X-Gm-Message-State: AB4q+uE8+zNhL22iBcyrpYSWBx/lZX8RcV9psAf3QhF4Rgvp4ptn1HZZ
	MAcvAKNkU/7k3J+YqSKfF/Pnu/ulPIPcbjlvR4QEmb9z7K1XgE6VdYVgw7NW1smAuzO/RekLAmo
	GWLnLFIX3KETIXWOxFDnaQA+IFeaOFqnxXzskXAm4vQ==
X-Gm-Gg: AZFdTZcZAGhTIS4uD00ADhJMs2XMZ4GaQLmuCqXgaw+Q00momLAWSnHiPZ9eNpya5Ks
	SSHq+gmevwCXRMcsUDxTiXJvleCelYfysqMlvC5jk5w8B8Fs+TKhsn13YxRO7QfTlcbt2+W9qpC
	mFy7uTdWT9L+nTCC3C8Br2/pZXO81Y43Rs4pRFNuO/HjAXJxF28GUAzxqunsB6pNLWLU5SHDbT4
	D03+KPYBZwa9H7t8Odo+nsJDLjzZBIIlVXFZ0BnwetpU+PRsjJAaYdTqdHsZ53ZyAIlvqo5cH3Y
	+xLtLWel2FPAJsOsjdAGB7d5xTqXN3qCBeOHveyg1A6LPnAE0yXtWW7xw+aACG7mfiHGBU2VzRK
	sp8wZR3mwUqXMyIFeAcl5yxWAC63dU4BX313xYaXBcwX07613EgsngI+wZ98/+vjHTbqOYdve5J
	4jYULNahBEMtHd1VWwNKwBf+VmclTXlCtFibKIp3aHH4rHw7XocCePD4dctwVTZdMPCCY1
X-Received: by 2002:a05:6402:c50b:20b0:6cb:3a38:6f35 with SMTP id
 4fb4d7f45d1cf-6ccaf496c4dmr1197364a12.9.1797606206560; Fri, 18 Dec 2026
 07:03:26 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218080359.19123-1-frederic.nass@clyso.com> <6e9428cf-632c-4546-ad13-d2c4f2ce3ae5@kernel.dk>
In-Reply-To: <6e9428cf-632c-4546-ad13-d2c4f2ce3ae5@kernel.dk>
From: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>
Date: Fri, 18 Dec 2026 16:02:58 +0100
X-Gm-Features: Aa3M54q9Am7ASui89YnH42NPP7QU_nHRd9nO2h4-VrrOT71-6i6odn9biKh7VpE
Message-ID: <CAFgQXt8x9cFFNYbzDEPFhu6v0Z44+bA=nzsJ-6VJjW-VRB=JVw@mail.gmail.com>
Subject: Re: [PATCH] block: don't take i_rwsem in blkdev_llseek()
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>, 
	"Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, Luis Chamberlain <mcgrof@kernel.org>, 
	Tal Zussman <tz2294@columbia.edu>, Tian Xun Ng <luckilystar08@gmail.com>, 
	=?UTF-8?Q?Th=C3=A9ophile_Bastian?= <contact@tobast.fr>, 
	Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jens,

What follows is an LLM response to your message.

On Fri, Dec 18, 2026 at 07:00:18AM -0700, Jens Axboe wrote:
> What follows below is an LLM review of the patch.
[...]
> The last sentence doesn't hold for block devices on current kernels.
> Since da06e3c51794 ("fs: don't needlessly acquire f_lock", v6.15),
> generic_file_llseek_size() only takes f_lock when
> file_seek_cur_needs_f_lock() says so:

This was true from v6.15 to v7.4-rc2, but it no longer is. The
condition quoted in the review was the wrong way round in
da06e3c51794, and that was fixed by

  1448959fe3d0 ("fs: fix the SEEK_CUR f_lock condition")

in v7.4-rc3, with backports in 6.18.y and 7.3.y. Since that commit
file_seek_cur_needs_f_lock() returns true for a file that has neither
FMODE_ATOMIC_POS nor ->iterate_shared, so SEEK_CUR on a block device
updates f_pos under f_lock.

The patch is based on v7.4-rc7, which has that commit. block-7.4 and
for-7.5/block are based on -rc1 and -rc2 and don't have it, so I
suppose the review was run against one of them.

> So with this applied, relative seeks from threads sharing one fd can
> lose updates.  8 threads each doing 1,000,000 lseek(fd, 1, SEEK_CUR)
> on one fd of a null_blk device, starting from offset 0, three runs
> each:

The same test on a loop device gives these final offsets over three
runs (8000000 means no lost update):

                            without the patch   with the patch
  v7.4-rc7                  8000000 x3          8000000 x3
  v7.4-rc7, old cond. (*)   8000000 x3          4006557, 3887625,
                                                3795021
  v6.1.187                  8000000 x3          8000000 x3

  (*) file_seek_cur_needs_f_lock() put back to what it was before
      1448959fe3d0

So the review's result is reproducible, but only on a tree that has
da06e3c51794 without 1448959fe3d0. For stable: 6.1.y, 6.6.y and 6.12.y
don't have da06e3c51794 and take f_lock unconditionally, and 6.18.y and
7.3.y have both commits.

> Can the commit message say what actually happens, and that the
> SEEK_CUR serialization goes away?

It doesn't go away on a tree with 1448959fe3d0, but the commit message
should say that and name the commit, instead of the vague "where
needed". I'll send a v2 with only the commit message changed.

One thing to be aware of: if the patch goes into a branch that is still
based on -rc1 or -rc2, SEEK_CUR on a block device is only serialized
again once that branch is merged with -rc3 or later.

For transparency: as for the patch itself, this was checked and the
tests were run (KVM guest in our lab) with the help of an AI coding
assistant (Claude Code).

Thanks,
Fr=C3=A9d=C3=A9ric
