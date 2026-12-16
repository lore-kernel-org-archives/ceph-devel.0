Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397254;
	b=rAVe7AG3QnkjGs2MqrCrmhO0m9AZrfWlrZvF+OCrpfCWUGo+n1SFS14mJ7M50woKlAFH
	 LkCf0xzlHP+S40/PtAKevMUaLGJvR3YnVD8nfViLh5rdUHSWb5Z10xSM7Aa8PTS3vzjmC
	 WmyWRpeHyj2Mxkj3Xd6Isl+XPhPPNyNlcu5TekFL6Kp+cRGQmmdX16jYYi8gkQtlvwlW9
	 6lD2wrApMcLjwU3B1Jek7cHf/FTRnL6DzsUx6ONz4H8P9FUfZLW2UK9WC5Kok5mKQCsir
	 htLsrc8LbWq8J89EqVNF4JY5RS+bVAFGmbmDoBLApiAXk0zCXM0apjwxyvYxqtjaObg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=k4HZjRyodAGEJHw+SVCysK0H/u3N9CeYy2o2o+N64JE=;
	b=I0hd0XA95fjz5B8V80H/AHCiICsm03O5eCymYFk7Pgh/zzbN6FESsvyR4g443MSoYZS3
	 IPIp6kBqmvMuQN0jSCP0surzll82y5D9xBoM2Pz1clkvJye2Ii9i+xnKNQJ/BbFqTfH6P
	 i01otY/vtbJUGHYxsH8U9y3WJq6jfFk35cizW0oDMF6viOaxI/9KrccI07UVkILlqPg2X
	 GozbcjyTKZN2yrsNd7pe/qSMqbRsZu/r0q1Iyh8kr+bEyq/Yx/Mgj1uCFCLz7CBZImo2X
	 k/rJEhQh5q7zO5XJkkfV7u30rthMdAIi6JV7oC5iHRqVtAjrzUFmwFo1igodiPCTAjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gEoFIQ+;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EE1606A321
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 05:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EE1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gEoFIQ+
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8654b652538so981147a34.2
        for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 21:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397253; x=1798002053; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4HZjRyodAGEJHw+SVCysK0H/u3N9CeYy2o2o+N64JE=;
        b=0gEoFIQ++wFRlnTg2BEC3yy+X6+P26wiKgvecvARdVpvhEtf5vpZo3ugzjC/5ipeVT
         caN5uhpTGs/rzX94N/PtEQYLzcnqIDqR/DoNB1OP4U4VQVEGtFH4HBacxbNnbFduq/KH
         JpIsp2UP3sfZc1iCR6a/neQkibQueyqRCvbSH7q3PwxtirQ+yviWrNSjIsE/0MPKKJ4Z
         Krdf+2EYjicg+X7k2ms88SKEP5gJ88rZ5+Fqy2LNCaRv2HTrYSFQyeb05vyTrvOXg6x4
         DJ8lerIZrnCVew6LfbefEl9KCFJP1J+fyMBx8lc0uemRM0VZ/T0e4KrqVwQuU9a8k6m4
         qTzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397253; x=1798002053;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k4HZjRyodAGEJHw+SVCysK0H/u3N9CeYy2o2o+N64JE=;
        b=pW0fmOhGDv/ypDUoS79LniHA+Qd2UaAIRw8xDZCN3NeldOWgR/RvPHMxEjn9Bvko/9
         uV8V0Wa6p6WwSzWJquCDKiQ5dbBfO84QiJx4sYM6zeESzIquFrAxLHhJOAR+WhJoo1SI
         wLnSdRKk5TzD6Qr0yCD0T8twQ0Gsmej3Bl+4aM11ygyssSt2nGEhmi3fpdSuTyLClE21
         k55XdvJ60XatsyiBgYtEGbiIv/17c55LvjQOYppDlcJlNnXNfooCtPwmRHiIZeDu4PKq
         NyYNSy8XmKaW9SH16Wza4qcAaS0O90yi2Zaqo6uYqNATYqPg9OaFk3lxtlWXzl4ZGJEm
         39tA==
X-Forwarded-Encrypted: i=1; AL+hErGy0SZzW9wAT9rXfMFVQeMhr3kVgP3bc/l6RiCftNummbvT6nbn4uGIo3cNi99WYfmcI8cuJS4LhTIC@vger.kernel.org
X-Gm-Message-State: AB4q+uE30wrTjCYhe+O94WF8UtVblqWbCjWe2R6FGqCsneXUSk9fZ30f
	DrUm2dvOodncFCj8dclEo8oAFyUbtE2+5YlX1GxWAd7hgK62uDwwBGO5Hd7RRq4ugwk=
X-Gm-Gg: AZFdTZfzpYwxVMY0OEiaUJbgu73mapiaGaxg2sliJrQahWhIacJa4eGk4lDaWmTQ9xS
	A0UhO/6p39SlsxNR0DfWb0b1efqeqWQTrElccEqE+3cPZ5J7wXq2RhmTWWNVi1CbvuGqT4I5OlX
	ZQoVEij0OHqy1hH6rZHp7MszrmEeU0HZZHUEHIm+jpja8J3tKdQl1fiJoRyYwA+tPnGYuVY4seD
	sFhDrFcF25ppBSijUAnDZJxTZ4uL88xYhDraWzoaQSWk6lGwRnRenvlpcYMX8PtfYzM6bIRCxo/
	jFW/JJjH0E05D9+d+dV+Vn1OTy3Gmurl/jzYDAyNpKo/zYjWwAPZEhfWEOd5PxpZB6+v3Zr4GQE
	iNq/XJL3gcncvW9tQfHOpCFLZK7+UZUqleTwePmS+SqBF9LpTL+TXSnswvVwIZ2ZU0Hm5DBF90l
	Kr6YqtR4JgUBXDlcUEnL1G9C8avKy+HzPCysx8CNYmCrXyr/jpyvHN+oGMUOAzX4PPO+k9d/2gR
	bUhgKEKEBwjScjHiYfUpnwSK3PV25g19/8ian37Ufd44HcPb3645tKRjLBJan6aCC0WAUO0R/wq
	2PVHODfLM4FXWU77d/q4tt9wUrU4xhgqx2HnBFKN7t1H8+oHtYlw79SkuA5w2Q2yN9LsMmJlx+b
	P3NdEytwCv8eAxbgKxDaRIJf9hmOfZeNvKpdBl1jALyyfNkCOU6Sv2u0zStotNgHYgSBL4OGIhz
	CNpEFDbyz94kr/bs0418oRBhQW/We8iCl0ddb0
X-Received: by 2002:a05:6830:3483:b0:866:146c:ff85 with SMTP id 46e09a7af769-8661cf85450mr801942a34.25.1797397252831;
        Tue, 15 Dec 2026 21:00:52 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e0fadsm4405286a34.22.2026.12.15.21.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:00:52 -0800 (PST)
Date: Wed, 16 Dec 2026 06:00:45 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: =?iso-8859-1?Q?Fr=E9d=E9ric?= Nass <frederic.nass@clyso.com>
Cc: Jens Axboe <axboe@kernel.dk>, "Darrick J. Wong" <djwong@kernel.org>,
	linux-block@vger.kernel.org, regressions@lists.linux.dev,
	stable@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Tal Zussman <tz2294@columbia.edu>,
	Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org,
	=?iso-8859-1?Q?Th=E9ophile?= Bastian <contact@tobast.fr>
Subject: Re: [REGRESSION] block: lseek()+read() on one block device is
 serialized across processes since c0e473a0d226
Message-ID: <ayIa_Vy0kAsRujRX@fedora-laptop>
References: <CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8cecNbDGjeBCmmQ@mail.gmail.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8cecNbDGjeBCmmQ@mail.gmail.com>

Hi Frédéric,

On Tue, Dec 15, 2026 at 11:40:08AM +0100, Frédéric Nass wrote:
> The lock looks like a leftover from the time block_llseek() open coded
> the f_pos update under i_mutex (before v3.11).

Yes, 5d48f3a2de56 ("block_dev: switch to fixed_size_llseek()") kept the
mutex when it removed the open coded update. I can reproduce the
regression on v7.4-rc6, and your diff fixes it.

The lock is not needed:

- the bdev inode size is written under bd_size_lock, and
  blkdev_read_iter() already reads it without i_rwsem
- generic_file_llseek_size() takes f_lock for SEEK_CUR, because bdev
  files have no FMODE_ATOMIC_POS
- llseek touches nothing that set_blocksize() changes

generic_file_llseek(), ext4, xfs and btrfs take no inode lock for
SEEK_SET/SEEK_CUR/SEEK_END either, and neither do the other
fixed_size_llseek() callers.

Please send it as a formal patch, following
Documentation/process/submitting-patches.rst:

- use git send-email or b4: the diff in this mail has its tabs replaced
  by spaces and does not apply
- add your Signed-off-by, Fixes: c0e473a0d226, Cc: stable, and
  Reported-by: for Théophile
- Cc Darrick and Christoph

With that:

Reviewed-by: Ming Lei <tom.leiming@gmail.com>

Thanks,
Ming

