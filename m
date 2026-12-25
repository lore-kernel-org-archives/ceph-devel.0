Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798169443;
	b=PtskDtgnKLuTLlm15frQn4RXu5L5DOX7xNl4DWHVrnzqaIVf8AbVV62kRsSAo8j9lvp5
	 fQoMjAGARlcj3MhJMDjLB5IBYqFGRNl1o8xuVMZhlGrDOYV0hJU0a9i2G6eXCKJrjf1y/
	 Bs8BPZfJg5H4PypDHj9X/kzbjTduq+4k/2ZtmxXNuopBrAwdXH2IDr4NW9FANGTwqRt71
	 r/h7DQJCQtD5oAl0hkP43ZBPwXtYKl6f0qycV+4UDwAbb4uMqGrT1XV4RJFJyFEBLHiks
	 Xt3k+8FRpAOmpuUwJ1NGLxqBlKugji07ffG6h/tg0NtfihkdJzgS0SDcjtvR1a3P5tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798169443;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=l+XAkkSVxVwM46lAuj+ac+fvjBu8VkoZYmGoWDucmHs=;
	b=DHeRltClbAPiNXbHqmA7NH+lD8w6RubY3XRkrB8L2Qx3mtqn0zMe13ng7CE7r5VB7IDw
	 M3gz7ds4wYt2CzZWt9LDkknendy43TRkcrQy8EZA9sxjGvCzJ69owDfK4JNjUFQjyhujD
	 rbKM0YmobMdsKNH9375iN357LXejAUaTSDiDQsOn1ZDIdW+Ubm5ALfiP/eY3vFbApVqcv
	 ClmIIlOjuI+3fKHN8sxnXadj38cWuyjS0pRcG6/c/Qt8uVBcZz4M1jEWfVRr/bLG6UGgE
	 eDjEaPA99VxMmAjl1BG+ZqJiKesjJvxtkAb16gifAq3VPjYzBbpwJKmqfwWzYYEeMEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B44606A68E;
	Fri, 25 Dec 2026 03:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B44606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jwWTX4k8czf7R;
	Fri, 25 Dec 2026 11:30:40 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: Re: [PATCH] ceph: do not clobber writeback error in ceph_fsync()
Date: Fri, 25 Dec 2026 11:30:40 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261224072030.3448263-1-dlzhangak@isoftstone.com>
References: <20261224072030.3448263-1-dlzhangak@isoftstone.com>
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
X-TLS: YES
X-ENVELOPE-SENDER: dlzhangak@isoftstone.com
X-SOURCE-IP: 221.226.109.28 unknown Fri, 25 Dec 2026 11:30:41 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B2DE360.007 by FangMail milter!
X-FangMail-Envelope: 1798169441/4jwWTX4k8czf7R/6B2DE360.007/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798169441.6B2DE360.007
X-FangMail-Outinfo: 1798169441/6B2DE360.007/4jwWTX4k8czf7R/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798169441.6B2DE360.007.4jwWTX4k8czf7R@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2DE360.007/4jwWTX4k8czf7R

Hi Xiubo,

Thanks for testing this and catching the second overwrite on cap flush
interruption!

I have sent a 2-patch v2 series splitting out the second fix with its
own Fixes: f4b97866223b tag as suggested.

Best regards,
Daolong
