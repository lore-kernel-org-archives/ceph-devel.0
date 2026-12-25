Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798171130;
	b=jngh8//JEjkk/O0YHF7i15xChya1/rXGW6G/YnGYgcyx0b5vC3zSegtSGvSTSG5bss7j
	 xXDBjhFblHK4kG6HYe1Vhj/uZerZmu3OTjOYZL3n/ecBwcTozX3tb9sazofJEaqVORIuL
	 Z4KQN3djyQcbCJjs82CqE3zIqPTrjp8HhpNQWxUD1H1f+n2YRoB30k69ohB4EecA9pJ22
	 8DKi/S4Km0K/38nKT12HXYJTlHDEeiy2y61s5Lm3/QK2wemoi3B7NHgIRvdpOntit5/Nz
	 AZlb0MUnInDPKulobXPSokLdb8vuFT6t3cDRDnbBM3fR3/bBkNUJNiJ9UYKvZQiolsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=H6coys8mGGxWmRrn2ut2FEh67QpzkAZUue7dYrQ6sIA=;
	b=FIlUiGWCqD6qzznWABTS/T0H31rcW8FJj5dXcHhsZbnsTAPnhqcN4bdZn4/fBiqCuUJy
	 k1RMV5yhsHhZ1Hz6ymNS7rz79p93zpJ6qg9aXCxe1K7Iz92Js4dF32ukRa0uMzfyR49T8
	 I/XnCFvUS0n/FecyS3/ZgRAbcEA+EuVeUAh2Go2C63W/x0PNBpDkD1jVTcH8eGFP7OX4A
	 9auc0JLEMou6EXZY7icudpRIoFtp12gqBOo1tuPNRH4Hn4FWobxw3JS82Rroq9iOdBpMN
	 DVa/y4M5yW6inRn/8B1+3gGjdXsN7XZgCHFX+h4ueFBzxxsOegXASCAI/N3ToLOw8BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oReKvb3N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7052606A31F
	for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 03:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7052606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oReKvb3N
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-681dc3c31ddso3145172d50.0
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 19:58:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798171129; cv=none;
        d=google.com; s=arc-20260327;
        b=KjT7BW9TBxW8+4tgrbCOq5vb7kUVnKmAuWaUjWOLadEhbbiovAF7XoO0nqF3j5A9gl
         Xc8Jgnm/Bom/3j2AQLvg+YDyxenmh2vbeJqZZbQ6JZrPp5kNMwtbbreOQixxG0L/+g9D
         N8hsV1PhAsCOfXBPfS6gtruv/kqToACLBMH7SBP6qxjpUMPp/B1Zk0emU0OYvU7AxF7z
         jvIXBQC19pJ9ZeCqnbMYHJhMCex33TE9QYGh9ffMw+MoqIeXbPBsCrF64bWWXJMgS57q
         ndb5pmNG3Kc1bWr42C6Cer86j16bEmzJw4bVciSWF707SRjprQucuXYn0lpYd0xZMxxI
         IjNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=H6coys8mGGxWmRrn2ut2FEh67QpzkAZUue7dYrQ6sIA=;
        fh=tdzPoWBiWYVr640wJ2ktsnHPtY7L+TDZ09sLugN62Xg=;
        b=A4Xj+w5/UDADLhvc39VYN+hfPs3KL2atDUC3DDO3AG5521WmdibjD+tr00EgXG65FQ
         EuWLxaL2weZzm9KuMkCqbXzEUjr4ug+t3CIirzZvN2XGFzE793+oCpOF7Lcdltie4l3W
         qKucZD3s86/en5S0rzkpF+0JmlzijXFSKdTsz1QukS/H9C1+95ypnR10rN/Yv0/ADg75
         kyKMv6LHPcnbBhumQu3rXJPqJxwnzluzLvRJXmwZWSBbB/CcwxHYftmgxk0O9ts6xb7D
         KVfoZULA7RAzpRfKLM/0Xm3YCBaqEx3At5VytfKw4EUGoyy0jwIlB3s4XLNuJp3bu+vI
         chbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798171129; x=1798775929; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H6coys8mGGxWmRrn2ut2FEh67QpzkAZUue7dYrQ6sIA=;
        b=oReKvb3NsWCfrtcUxiVf6Hlr1yppazBvFCbb6ggHlEzUqDQ4pO3qEFG3SC3oi2zzWf
         jyw2pt0C4OCbPmh6iRcX9Yt1z8cYxfsVMZmKa5e4nykgbiNCLcmTYQAabaeB+k4h5qIe
         8652B2IzantAAYQ8JxAyMQoXAxWHdyc/U6zscVrmKMKeb2gxsQxDFQhWf/69jHJIgA2X
         Ej9qJmdA71qEm2ee0c01wQTzwypApRuVAQkI2DXxC/3apJhwTbbL5DWbpKu3HoLDqi96
         T4OyFTF/RU0Q91fYELUawJ6QLrX+kJkNp2pdIbCDKxkiX3tZHlJmq+6RFnKL7gIwAabt
         resg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798171129; x=1798775929;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H6coys8mGGxWmRrn2ut2FEh67QpzkAZUue7dYrQ6sIA=;
        b=oumc/093L9rxhYtxmziYP+hZe0aoirOFtpqbx9PjXh4iR3Rzd4WQTAKW7aBJ2rO8Wm
         Xvwfhv1e/u9P/cEr1H0b4PP+NLNoGzULbzPSTPK39KQPL46SQ6HNzAhI4PwBGLvv08Ad
         p3cBZoCQvCWPaNIAHY2qhaf0Cw8cgkWVSbvPLfJf1gURWVzlIWi9z8L0CYkWFELTPMf9
         JvmghV0SOVy28tfzZzFHCVC8vP+0fhNIF4wJL/4rfAAXXBvzPuwNWqhdnXku+NC/NhLp
         6PLgDLEhTB5lJqQNPllv5v/oz7u8mKvyxrZt/073U9BgjNBKcZaHJepw+lAFesFOttHm
         0wwQ==
X-Forwarded-Encrypted: i=1; AL+hErEfMaMAq5WRW0Yq6zQiNstY+cHrr3Txh4HCdvvSTBfxfqBMWJ8gfk0wW5cXOr3JzBg2DIiVsSwVHGsH@vger.kernel.org
X-Gm-Message-State: AB4q+uFHKzDBWn+b9Sgay/9pJ/T5b1RW23NBNtnMDPTKVPgQ5yCLdJsJ
	20Oc5Yg616gAy2xJwsl0ptv+uXJ+bNN//SAQQzZkBUpkjVs4aNSb1Wf/nDhCZpAfuP2HnCDnEzH
	EIVX/8Tr08vloJNlNWy23LaX2AqZ4U4Q=
X-Gm-Gg: AZFdTZevzpkayqfIArBonkyk1e8gh1nNBd7uubVRKR7ikI9WGaQZIBqaRM6eUNAi8pU
	ZrJh9KPe6EDHUw8PIbh6yENn0+3sg9XviqdvZ8iS8w2pSvhkylUSNffnQiWXCiYLjI+p+uKE+Tl
	q6KHaDJG0crbxILfSPJrPl8BLwIIGpIXmKdGUcBsl/H0xBLau6HOWG+gUSwdqPZsNkTesUEaTui
	y+99s6i0hIX+VBoRvluT0moEaWosdQNpr3rePgipnmuO/xdgly6popUBwj8LQF4wJYOvrDaO+Kx
	9mWU1ef8X1FHAoEsKSpMfXkNt/CHbUyPtXOVBT4SF42wHToX27SikWM42SThYf7td4CvfRy4tv+
	2dKpEWtyfo9RjOlmqlfgKsBDxqmXIQ4rKyv4RPn5TNFozQHj4K4xGHonF
X-Received: by 2002:a05:690e:4593:10b0:681:d2d7:2f5 with SMTP id
 956f58d0204a3-6820884f755mr2854962d50.3.1798171128616; Thu, 24 Dec 2026
 19:58:48 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221011645.62913-1-davemadmaxxx@gmail.com> <259cd843-0aaf-47d1-a727-8f7110ade834@clyso.com>
In-Reply-To: <259cd843-0aaf-47d1-a727-8f7110ade834@clyso.com>
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Fri, 25 Dec 2026 00:59:57 -0300
X-Gm-Features: Aa3M54qnL1x4jwICphRJjVbGOtoGuQ46j95cMEZhRIlFq1pD1X1nA0DrIvTSuCw
Message-ID: <CADy8qZgVmkuhY31N4p8FRZJ6Y9nmOGQtvqhY4Fjn8UCdKYXs3A@mail.gmail.com>
Subject: Re: [PATCH v2] libceph: allocate osd_primary_affinity before updating osdmap
To: xiubo.li@clyso.com
Cc: idryomov@gmail.com, amarkuze@redhat.com, slava@dubeyko.com, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Xiubo,

Apologies for the mix-up -- I sent the wrong patch file from another
branch when regenerating v2.

Thanks for catching that and for applying v1.

Best regards,
David


On Fri, 25 Dec 2026 04:46:00 +0100, Xiubo Li <xiubo.li@clyso.com> wrote:
> Hi David,
>
> On 12/21/26 2:16 AM, David Maximiliano Hermitte wrote:
> > In osdmap_set_max_osd(), if map->osd_primary_affinity is non-NULL and the
> > kvmalloc() for the resized affinity array fails, the function returns
> > -ENOMEM after having already freed and replaced map->osd_state,
> > map->osd_weight, and map->osd_addr with arrays of size max, without
> > updating map->max_osd.
> >
> > When called from osdmap_apply_incremental(), this leaves the live
> > ceph_osdmap in an inconsistent state where those arrays do not match
> > map->max_osd (and are smaller than map->max_osd if max < map->max_osd).
> >
> > Allocate the new affinity array up front alongside state, weight, and
> > addr before mutating or freeing any fields of map.
> >
> > Fixes: cf73d882cc51 ("libceph: use ceph_kvmalloc() for osdmap arrays")
> > Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> > Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
> > Tested-by: Xiubo Li <xiubo.li@clyso.com>
> > ---
> > Changes in v2:
> > - Add Fixes tag suggested by Xiubo Li.
> > - Add Reviewed-by and Tested-by tags from Xiubo Li.
> >
> > fs/hfs/brec.c | 31 +++++++++++++++++++++++++++----
> > 1 file changed, 27 insertions(+), 4 deletions(-)
> >
> > diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
> > index b8d68209f..8ef270fa3 100644
> > --- a/fs/hfs/brec.c
> > +++ b/fs/hfs/brec.c
>
> It seems you post a wron patch here. Since this has been well tested and
> reviwed in V1 and no changed needed. So we will apply the V1 instead.
>
> Thanks
> - Xiubo
>
> > @@ -150,6 +150,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
> > }
> >
> > if (new_node) {
> > + struct hfs_bnode *parent;
> > +
> > /* get index key */
> > res = hfs_bnode_read_key(new_node, fd->search_key,
> > HFS_BNODE_FIRST_REC_OFF,
> > @@ -159,19 +161,28 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
> > return res;
> > }
> >
> > - hfs_bnode_put(fd->bnode);
> > if (!new_node->parent) {
> > hfs_btree_inc_height(tree);
> > new_node->parent = tree->root;
> > }
> > - fd->bnode = hfs_bnode_find(tree, new_node->parent);
> > + parent = hfs_bnode_find(tree, new_node->parent);
> > + if (IS_ERR(parent)) {
> > + hfs_bnode_put(new_node);
> > + return PTR_ERR(parent);
> > + }
> > + hfs_bnode_put(fd->bnode);
> > + fd->bnode = parent;
> >
> > /* create index data entry */
> > cnid = cpu_to_be32(new_node->this);
> > entry = &cnid;
> > entry_len = sizeof(cnid);
> >
> > - __hfs_brec_find(fd->bnode, fd);
> > + res = __hfs_brec_find(fd->bnode, fd);
> > + if (res && res != -ENOENT) {
> > + hfs_bnode_put(new_node);
> > + return res;
> > + }
> >
> > hfs_bnode_put(new_node);
> > new_node = NULL;
> > @@ -482,9 +493,21 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
> > new_node->parent = tree->root;
> > }
> > fd->bnode = hfs_bnode_find(tree, new_node->parent);
> > + if (IS_ERR(fd->bnode)) {
> > + res = PTR_ERR(fd->bnode);
> > + hfs_bnode_put(new_node);
> > + fd->bnode = node;
> > + return res;
> > + }
> > cnid = cpu_to_be32(new_node->this);
> >
> > - __hfs_brec_find(fd->bnode, fd);
> > + res = __hfs_brec_find(fd->bnode, fd);
> > + if (res && res != -ENOENT) {
> > + hfs_bnode_put(fd->bnode);
> > + hfs_bnode_put(new_node);
> > + fd->bnode = node;
> > + return res;
> > + }
> > hfs_brec_insert(fd, &cnid, sizeof(cnid));
> > hfs_bnode_put(fd->bnode);
> > hfs_bnode_put(new_node);
