Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303489;
	b=kPVC+2h3Ra8frytPMSlO7owDxK8QWsJQGnIKxWxFNa5jF7iA3T4EcQwCh1A9cr+lTikK
	 Nbhc/F3DEMoAyWLAN7dMP5faoz4BkKvqWstHoaZfKi6/BCOqhKx0l1Ye1HQa6feCfAjVv
	 9sPZZeFcvDT+wu4i6afX3tJQ+5lGCdbEzDYW5a05OXv2LLwOXKlG25GBZrm2sAm5N5obk
	 o5xg/TMTgcUEwyeocvrKL8k4vro7eGnGGz8RExkuRszfZbZ8sgbrqGjGPWwbVNtUWyIcO
	 v6KbrtvPpNQZabKGPSZInkWuhGPikkZrGEhkfwM9LhM9gSNWPlc5K3iPlZUbxITlgBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5j+o02WXyOWeqHlwXAxN719OISp8q9FtOQ8/kTUiSK4=;
	b=sx6u6Ojfjq4oPHJdFnWeMepIM97h0ru6taZfm0I3f3WZt3vNIAoQonljxEBXAyF4gAy8
	 1XFA6xd24/O2ddSx3jWWe70U8P2zP5Cyszu6pK/pQITddxC5IiMBixX5Hccv69jiFDQ1N
	 9uJ9y0HTeOsaPyeEGcdTaj80J4sGUk36MQ3QO+msPdi7Uczdt7d2KoAn37PbHsCcEhGdJ
	 Fza2P2RgOUa/m3lyA7rnBaMyYMBcYhu4BMbC6GxdTFnvaE+kzfgKsTi5KUMXFXEeEb054
	 nnOcBqp2UrZZgYpYt9evp+QpQRivpN0Xf8LON2ANRuj5lfZgrFjcv9FGRoOUzVuL/Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=fL7eZTT+;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339F8606A31D
	for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 02:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 339F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=fL7eZTT+
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so1815135e9.2
        for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 18:58:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797303486; x=1797908286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5j+o02WXyOWeqHlwXAxN719OISp8q9FtOQ8/kTUiSK4=;
        b=fL7eZTT+F1xwfvgAbBV1arYRHRjUzWBlF3vkQI1x4P0ke2ZgzIia2bsRcwq/YBeX9i
         +5iuJseCvAgOYoqyrv/ao+mSVaqpjRacEpGKMfrxWXGm2gZq8ir9LAdWCcR5D0O4WnLs
         cbuW7FeQEcdt+mqjFgR1HGsQKiKL9Kzu05UlP0SG4tvUStTtKhIjMGjI0+cKRaUZXxEB
         A5rsOfcHZrRsScwSMZvENaUfS+NIQTG5g8nqACuwIp9Bhs9w83uQ3Yk1iq1Xr43T/KIa
         ZKu5YcFiqSZajqg89cIbT59j3wEfWcIvU3qyY6hpuWT7DgRQrmvD4eVu0JqA6pbzirQE
         UWxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303486; x=1797908286;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5j+o02WXyOWeqHlwXAxN719OISp8q9FtOQ8/kTUiSK4=;
        b=soO5qcXojN62vAj1m33MhkoDVM8uel+g6LYF9SxYE++mY+bgFX6vPVk6+mXQnqPJd7
         ZDAKiOYseN9QAdCdcp2MuuQpbRhf4r7jw/4s282fJISXROEjEQln6ErqB3a+3nOYk0lP
         kEbD1VZvOyl4rIR8cOqrAVUhD5YbIZfBWlkhZ0VWhrBmbG16QGfJuWb1eNMQ6pbNH9zl
         hNNBEz7wY8ePB+unRjuwQxM6CA/lsetzngndVYJWd2LWhiLT4CgT23UtOZslwInVpMMR
         teE8z+OmF2Ue/NU4dlKPLdFcfJaf2RGcEru+ynULGrnuaGAYfuMYPVilVHDsq3fUx4jc
         lyeg==
X-Gm-Message-State: APuU4Z/h3WkXERu8jWbin084pB5GUgk+adDs8hNafY5aB1eVbAAsi8V7
	br2TcOrpWPnP66nY9QQtuzLhjTVZEfZ1tVFg6NBoCDuRCl0P2eIW34gjAPZEs9OpUl6QMU+i7lj
	XiPxsf3F6bg==
X-Gm-Gg: AZFdTZdW9K4ld/WfcUAtamRZpO48VmRohrgS4CF/lvA/6A2lYhwaIhpyZrInlb5yR0k
	NTp537KnifXTyjcLAVNrCEM+rwfCnxBTDHckMPdl1pMUhYV//7RD1Erf6/RF/uT+l6dwdQDIQlD
	izbvGmiE8jCvpyHbs5YMkeLZ2il5VkEOnCnK7J4PE9zw9CkEJpInXKFhrEQYTKfnHGi4j5g4jMl
	cZRwV9FwgcmE17EjBChx5rIlxuWOsF9SVCTnAuz/VxNuMGJfLFKddzl3duaEgro9btx6op789IW
	1KRs/dEM6CauH92CVrzOizEsg+FZO+N29I1TAsSP8CiRoD4MTONQkomjsLfycUsrWVuBb/q+9j1
	LFyjWJFygHfT9MCm7Rw2Dzkz+TcI2StjV9RhxG9eC5A6kCBeX+eqpTbqhwO8KOS+ZOdSZ4N7oBd
	Ix6f4pHQvAJGsreI3e//7QZgZTz5wOjrHOFy3pGrVdNh1YNjtzUGRvTlfA5GX25aUXEPJUPVsfp
	hu6wH5ELj0Z2VGeB23Xi14GNHG/E6+ZJtBdbylMKJoXcbIrWexmbXC7t9CXiyHJ/YzkbbAMXw1b
	ZzcJLeOJpiXtnNhc/vvqE4s2sbixPX9mtdjTr6Wwn9h0j5ajdHZi7h8mwncSp2IiNq+gsGSpQbD
	2MP7bNw3P8LYIn57cVDpXcaCdwM3NKAKGBp5f+9HQ6Ug86Tqziio3bfmtKsbizQ==
X-Received: by 2002:a05:600c:4f41:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bc368888cemr155066965e9.19.1797303486349;
        Mon, 14 Dec 2026 18:58:06 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90e89a9sm12176852a91.0.2026.12.14.18.58.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 18:58:05 -0800 (PST)
Message-ID: <259f855b-a05c-4683-981d-4c4aa63b16ca@clyso.com>
Date: Tue, 15 Dec 2026 03:57:55 +0100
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
Subject: Re: [PATCH v1] libceph: replace undersized receive middle buffers
To: Jerry Jiang <kj2864@nyu.edu>, idryomov@gmail.com, amarkuze@redhat.com,
 slava@dubeyko.com
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 co+a9f1a2fc804a2921@bugs.sh, stable@vger.kernel.org
References: <20261118003641.1069010-2-kj2864@nyu.edu>
 <CAPqbLS2h2QT=z4QXCGOTeP5BWtrCShWaLGf1UvU=cRg+fRrMdg@mail.gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <CAPqbLS2h2QT=z4QXCGOTeP5BWtrCShWaLGf1UvU=cRg+fRrMdg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Ka Ho,

On Tue, Nov 17, 2026 at 7:37 PM Kaho Jiang <kj2864@nyu.edu> wrote:
 > ceph_con_in_msg_alloc() can reuse a message whose middle buffer is too
 > small for the incoming middle length. The receive path copies that
 > many bytes into the buffer, causing a slab out-of-bounds write.

Thanks for the report and the patch, and no worries about the Cc.

The bug is real. I reproduced it with a fake msgr1 monitor that sends
two AUTH_REPLY messages, the first with a 64-byte middle segment and the
second with a 4096-byte one. The mon client reuses monc->m_auth_reply
for every AUTH_REPLY, so the second middle is received into the 64-byte
buffer allocated for the first one:

   BUG: KASAN: slab-out-of-bounds in _copy_to_iter+0x96a/0x1950
   Write of size 4096 at addr ffff88810254d600 by task kworker/1:2/2520
   ...
   The buggy address is located 0 bytes inside of
    allocated 64-byte region [ffff88810254d600, ffff88810254d640)

However, the same issue is already fixed in the ceph-client testing
branch by

   5d2e1e3b4ae8 ("libceph: refresh middle buffers for incoming messages")

which carries the same Fixes: tag and Cc: stable, and makes the same
change: when the reused message's middle buffer is smaller than
middle_len, it is put and a new one is allocated. Your patch does not
apply on top of the testing branch because of that commit.

For the record, I ran your patch on a mainline-equivalent base (the
testing branch with 5d2e1e3b4ae8 reverted) with a KASAN kernel against
the fake monitor, with middle sizes 64 -> 4096, 4096 -> 64 -> 4096,
64 -> 0 -> 4096 and 1 -> 65536. It removes the out-of-bounds write in
all four cases and every middle segment passes its CRC check, the same
as with 5d2e1e3b4ae8. Without either fix, the first case gives the
KASAN report above.

So I think this one can be dropped in favour of 5d2e1e3b4ae8.

Thanks,
- Xiubo



On 12/14/26 8:29 PM, Jerry Jiang wrote:
> Hi libceph maintainers,
> 
> I wanted to ask if anyone has taken a look at the issue? Please let me
> know if any issues arise from my patch and what I need to fix.
> I also want to apologize to Xiubo, I accidentally left you off in the
> email, my apologies.
> 
> Sincerely
> Ka Ho
> 
> 
> On Tue, Nov 17, 2026 at 7:37 PM Kaho Jiang <kj2864@nyu.edu> wrote:
>>
>> ceph_con_in_msg_alloc() can reuse a message whose middle buffer is too
>> small for the incoming middle length. The receive path copies that
>> many bytes into the buffer, causing a slab out-of-bounds write.
>>
>> BUG: KASAN: slab-out-of-bounds in _copy_to_iter (lib/iov_iter.c:77 ./include/linux/iov_iter.h:86 ./include/linux/iov_iter.h:308 ./include/linux/iov_iter.h:332 lib/iov_iter.c:197)
>> Write of size 4096 at addr ffff888023765000 by task kworker/1:3/4983
>> CPU: 1 UID: 0 PID: 4983 Comm: kworker/1:3 Not tainted 7.4.0-rc3-g666539eecdf4 #1 PREEMPT(full)
>> Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
>> Workqueue: ceph-msgr ceph_con_workfn
>> Call Trace:
>>   <TASK>
>>   dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
>>   print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
>>   kasan_check_range (mm/kasan/generic.c:186 mm/kasan/generic.c:200)
>>   __asan_memcpy (mm/kasan/shadow.c:106 (discriminator 1))
>>   _copy_to_iter (lib/iov_iter.c:77 ./include/linux/iov_iter.h:86 ./include/linux/iov_iter.h:308 ./include/linux/iov_iter.h:332 lib/iov_iter.c:197)
>>   simple_copy_to_iter (./include/linux/uio.h:228 net/core/datagram.c:521)
>>   __skb_datagram_iter (net/core/datagram.c:435 (discriminator 1))
>>   skb_copy_datagram_iter (net/core/datagram.c:535)
>>   tcp_recvmsg_locked (./include/linux/skbuff.h:4268 net/ipv4/tcp.c:2851)
>>   tcp_recvmsg (net/ipv4/tcp.c:2955)
>>   inet_recvmsg (net/ipv4/af_inet.c:894 (discriminator 1))
>>   sock_recvmsg (net/socket.c:1154 (discriminator 1) net/socket.c:1176 (discriminator 1))
>>   ceph_tcp_recvmsg (net/ceph/messenger_v1.c:34)
>>   read_partial_message_chunk (net/ceph/messenger_v1.c:975 net/ceph/messenger_v1.c:964)
>>   ceph_con_v1_try_read (net/ceph/messenger_v1.c:992 net/ceph/messenger_v1.c:1245 net/ceph/messenger_v1.c:1417)
>>   ceph_con_workfn (net/ceph/messenger.c:1576)
>>   process_one_work (kernel/workqueue.c:3495)
>>   worker_thread (kernel/workqueue.c:3578 kernel/workqueue.c:3659)
>>   kthread (kernel/kthread.c:436)
>>   ret_from_fork (arch/x86/kernel/process.c:158)
>>   ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
>>   </TASK>
>> Kernel Offset: disabled
>>
>> Release the existing buffer if its capacity is smaller than the
>> incoming middle length, then allocate a new buffer through the
>> existing allocation path.
>>
>> Fixes: bb257664f748 ("ceph: simplify ceph_msg_new")
>> Cc: stable@vger.kernel.org
>> Reported-by: co+a9f1a2fc804a2921@bugs.sh
>> Assisted-by: LLM
>> Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
>> ---
>>   net/ceph/messenger.c | 4 ++++
>>   1 file changed, 4 insertions(+)
>>
>> diff --git a/net/ceph/messenger.c b/net/ceph/messenger.c
>> index 212e7797f9e4..ccb650708663 100644
>> --- a/net/ceph/messenger.c
>> +++ b/net/ceph/messenger.c
>> @@ -2098,6 +2098,10 @@ int ceph_con_in_msg_alloc(struct ceph_connection *con,
>>          }
>>          memcpy(&con->in_msg->hdr, hdr, sizeof(*hdr));
>>
>> +       if (con->in_msg->middle && middle_len > con->in_msg->middle->alloc_len) {
>> +               ceph_buffer_put(con->in_msg->middle);
>> +               con->in_msg->middle = NULL;
>> +       }
>>          if (middle_len && !con->in_msg->middle) {
>>                  ret = ceph_alloc_middle(con, con->in_msg);
>>                  if (ret < 0) {
>> --
>> 2.43.0
>>

