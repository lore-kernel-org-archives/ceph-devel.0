Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261701;
	b=1FAOehbApieZfqdMuZuRVp0uRDFyqeiyEtosd/v5y+xYod7Tyb9eGb9XrGR3Ni0q9Sgd
	 i0DLaydUTM84aVZrsV+gwwEIKmeNjSMKE+QBmTkKH0K7tqn7wSx2lmjRq/wDTLb/cEl8y
	 tmVTf2P02tA0esVA4KnXNoId4yk3oM0U7XvNQs0YFBUCTlW3d3gEa50MygM72w1Yk8lpl
	 7VaDeAj8gJwTSdfEG8w2sxn3Hh8k6XwljAS5O+MKMnWEc/2syZWgWEVvbUv8EaVMHEcrw
	 t0HAVzcXnTOgIBXcc/t0tqNKnHPVLijATOYPgN1WVv6R7TZ3yTk9MhKsT5agKNedGRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261701;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gZ8NvihOInrMoJQh9/VvMh/FPSIw5K2HO0b1tQLZtyI=;
	b=lUp87sFY/LNZedxiKexNwBekfL/2kzI5x26A8v1pPLvCI2ztqEYYZGielJiC2Swk2H+x
	 t9V0RNFG7r7FG93U/Xp7PmqrSmbj0UHxcNcvqD4mlF6azBQyh2vGhP7IMg8d5g18oKNLf
	 0BsEZ6rSW/Pm4w68jm/4Jn5iDzbJr6ZWBNGD5ZmLeRwg2MogZ3kcI1qQqK97wlkWHWduy
	 XxZSAs0+O/fK7vi3H8l/gKzYDWTsBeCDV6ECz14MnLofhC4MBe4OsjaVTCrh3lFCOPprB
	 x4XDoiBSD4ONpJT31H9EIEmIVjhqazka8lzdEOGc8ghKYNwP/2dj+FhPkuKH4x6I78g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YyPcvhwT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Fc61H0bJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BAD606A31D
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 15:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8BAD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YyPcvhwT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Fc61H0bJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797261699;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gZ8NvihOInrMoJQh9/VvMh/FPSIw5K2HO0b1tQLZtyI=;
	b=YyPcvhwTJOhKCORGy97avvKxixFtCjpUzMyHIVQKVcDJwxHIQndgMJcCnVQsobVUAr3jzE
	QtmWWi+i26ZOdGqV19vLoEjxrc05pfyKRq/THCjKuZNi3HHm1xVAtNvGGdjdTtW8vxKsQA
	M2Fjc6nl7dqbHrcVuWnPD0ILP7PldQU=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-600-YQB2PtQVNv68737pR8mxag-1; Mon, 14 Dec 2026 15:21:38 +0000
X-MC-Unique: YQB2PtQVNv68737pR8mxag-1
X-Mimecast-MFC-AGG-ID: YQB2PtQVNv68737pR8mxag_1797261698
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d53d0bd3dso2004761cf.1
        for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 07:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797261698; x=1797866498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gZ8NvihOInrMoJQh9/VvMh/FPSIw5K2HO0b1tQLZtyI=;
        b=Fc61H0bJAxsZ/0KsF8MegAvZKp2Wfm7zTXIRgYJflxQly6TXw1s1vm6mDYE2KNX/o7
         h26kH7fjP2K081PpffHbwou6qWAzYCiCM1eRtf9fzQPapusNDXES2FeSfVY6qCnAC79r
         iEmYlHdNjlnjM3pr738PW71tBY7jIxrqYJ4uebs99TXyPCyjsiXAp1QzWIexDjVo/A1Y
         d58t7fCYiPVdYcCZpcorOOMrYYfughZUkqwX5sHG6bwEhLF4/2XETHVtAUjjz0+0kSZb
         JVVrQ1aGWhuaZolD0KPi/1Fd5HTiO1qCON0ftNNUcn/a33jTF5BlR6pjVT88ae0nQMEA
         K1QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261698; x=1797866498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gZ8NvihOInrMoJQh9/VvMh/FPSIw5K2HO0b1tQLZtyI=;
        b=E1yWHYZLA+dE97F7bBwEZ6GBtu0IiZoWuD0HY3+1V3A4QT+hi3pKBqUEfwzP5fThp3
         dWMeVmYmA67BTydIqShqXPVjILIfVNwFd+88sBxAFrCirLhXW5f7K8dgv7jD3O5nya4f
         xm0xUxmzTz/T3OjXtqFXXWVgbVdH8DgXqW0gDAGHkXOK+FMBoMTUOkenyh5i72skVVr2
         y2Wb69orCZ3g+uHxJMY/pIPJTBpjOyWLQsQSzoawgB8gL4zfzkdtmo9y5L+V3SSdKKOH
         gZ309Tc56fRhmsk8/sFm00toNwDoeng4Eo25jcYVO47f/e54q4/3a/6yDej1nYE8rJpd
         Yiig==
X-Forwarded-Encrypted: i=1; AL+hErEx1UtUOJl/iPdjuBuOOpvYNPdwFO0puvhOqzJ3m7H5xzYdGK/JelfhhBJ+EG3pn4nCd9Lc3e5N3AKq@vger.kernel.org
X-Gm-Message-State: APuU4Z89iyVgnbwJPNS4+NUtrwM6E86R7HeUiteJQIdfsgqxcSY/KMyi
	/PTpRiXSvXKmuZqE3/Xv2OGUMq2IiP/GhIaGEIWnT8y1Mxn4gmnZb/2wMQM50+XEM9BVPOOpuTR
	2aDdGggq0q+QPg6q8UIcpabsauMNWqWwgNge8EYXAdIYSLdbKzeKx0Zhpma+OuL0=
X-Gm-Gg: AZFdTZe3sANOq/S8dG5bqMIztHGb19bDa/IgNu+oHt8lLtwh3lmAQSdAuAwFO/ukc97
	3xpShhLvfW9KW8vp8IpRfgIRZISd7XCFpaO1u0r54DqF4QYSyNyh25kIlobWmpc/F72h7wry/Tt
	qXk7FFHU/+0HoqvSjaTgQj/R58q7q7neLs+nh0TmMBxevOofrTrCwpXmXa7iUTDxWcx2g2EJ5W/
	PRsgHJQB1lk1Q2Q/4dv5FeGU7iGfa3PZbDI0KdWxqoSSVxSCIjzoS48vq2gjn/XBnlGKU0FERKS
	TLnTyPQpik+IO5So+/VV84Ai41zHjzq7BCYwMyiLMEaggnLlxFkqCsDPc4nFpCHi3mCXIJom/ws
	EVvKoqohkrdMqTb/NJY2Fb5DBjzGtOgeTtneDqlYlWdNkN6akWXpZ7Ap/rFbBr9U7DKpWsDNDLH
	U+OezzmmJ6E6JeDni2WihRWfTxONyf6LUaFtvDiQM5qmWeUsX5TiWJ5uUfTbCwJ0uc8AYQc2HCS
	M6po1vdUN3+emS6lN0o9LclMjZpR9DDDZedZmcytDsbypphAP0g
X-Received: by 2002:a05:622a:e351:10b0:560:2027:3b11 with SMTP id d75a77b69052e-5602c13e1f2mr4425901cf.37.1797261697724;
        Mon, 14 Dec 2026 07:21:37 -0800 (PST)
X-Received: by 2002:a05:622a:e351:10b0:560:2027:3b11 with SMTP id d75a77b69052e-5602c13e1f2mr4425511cf.37.1797261697122;
        Mon, 14 Dec 2026 07:21:37 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd73afesm42862151cf.22.2026.12.14.07.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:21:36 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ceph: validate split array counts in snap messages
Date: Mon, 14 Dec 2026 15:21:34 +0000
Message-Id: <20261214152134.3513049-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210040643.20-1-shxzhaosr@163.com>
References: <20261210040643.20-1-shxzhaosr@163.com>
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

Hi Shirong,

For non-SPLIT messages, if skipping the arrays takes p past the end of
the message, ceph_update_snap_trace() currently fences I/O and tries to
blocklist the client. The new check jumps straight to ceph_handle_snap()'s
bad label with close_sessions still false. That drops the notification
but lets writes continue with a potentially stale snapshot context.

Please keep the bounds check before advancing p, but share the trace
error handling with the non-SPLIT array failure path. Fence I/O, try to
blocklist the client and set close_sessions so the existing cleanup
closes the sessions after dropping the stopping blocker.

Thanks,
Alex
