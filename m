Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.185.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914132;
	b=Ka+kJ4luS/p1JzX3i9vwvxl+Ym6UTjRt7xgEcNI8jfqgv3DwTmav/f0l8gA4q+ShYUfm
	 sfXA2nc7Ixq24YF1WI6jbOhsnyY5SgrIojc4r4zzQc+bGIpUbRQdZEwokz+IUY7E/nFZJ
	 XkJsZYU5c/jG6i6r8MQB4TYJWf/iNuAwt3IwhI26yuI0d++3/018yKHrcGVEarCvuj6xK
	 MX8oJ2l5phwK3UcXWjOk8cRaVM5wYbtMj9AZtzPXsuEQPjrV5y7UT6XkJaAgRwKYYyo7o
	 WkC2Yp8tG0Z5aGK2LNDL0Ve+k6OEc5SfCGkGOlbb29RUWjh9V1ETv0bPRnmHMHjthrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914132;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=jFjrwKB97tSAz2t0AhzRtdRWb6dfafFsJG2TupShW3Q=;
	b=iKNCMhHbB4BQJ5vl4L48pDXLvLHj6XOSgQt5KgJeTWzjT/b7z36+VlP5zXoMIpV5C3eZ
	 RaI75whLRUqivbmp91Iovgaadx7cqauj/jUF2R17qjxPhDh2dAMz8pVu0PMVUpzNZlM6N
	 h7XF/TKQCfoDcWHSly/SmF5Anr9RBn15WpVIPnPaMpFumQ7peRypSfNlVPZaeodzF9+A2
	 ZOS+A4BInEOzyLtgkDHSwzQld0dTvBPD9Y/pCMr/YFhy+Rq6lTQ5X1LN6wvLaW0hkMnNx
	 dHWiG4sHtf4pHFknncwfb/ZmQU8bTxt5gx8Vj1+3kv/8T31JjjD10EtOte8Bf8rpohQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schaufler-ca.com;
	spf=pass smtp.mailfrom=schaufler-ca.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=t52bwLYx;
	arc=none smtp.remote-ip=66.163.185.38
Received: from sonic313-15.consmr.mail.ne1.yahoo.com (sonic313-15.consmr.mail.ne1.yahoo.com [66.163.185.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B00D606A685
	for <ceph-devel@vger.kernel.org>; Sat,  2 Jan 2027 18:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B00D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=t52bwLYx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798914130; bh=jFjrwKB97tSAz2t0AhzRtdRWb6dfafFsJG2TupShW3Q=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=t52bwLYxjXOHKL8EECbq904N8XpEBnxIEOyHLvt9XrE7HHQ1ZG1uluZfIyiWQnv1wDBq6DkTwmI
 4MD4Vbwzmkbu72bQxd5lc44/TPqyKVYCxXlOatyI7xoaTiRRw4RD6YvCHN8Ttso5qxrFMrybPvh/r
 RG510CnCK5BYoJT7eI20TieEUe6LECBG0sKe3Rb7lYl/FJ0EghbgtgitKbB8K0ubutXcuKbmZQ72D
 1aDd7D3XLkopIcxgHzWBFdeAlGAH1aaji2XUxeLqWvoYhitNGE0NwXcraco5izDHyc8KK4S43wlET
 1YErjNbp7tAafi8yrnhJVxgV8jwTciGQ1aXA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798914130; bh=dr/S7QPsbQxJn7p4TwmiT/Ej6Gz8BwrzG/vXrDYWp7d=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=L+58TqDCccxLYi4Paru4vbRs5Q+
 8OcGgSWuiSkmNmlSMoDryNkcyogIsjA06w6aO/cinfZ1ZNPEXa03LHDs1n5tJV3x6WnxTrh2aHzh+
 uTKicp2gVzAQZ0ipiG2HxViS0j4HM6dU4haLwCQO7RJRtNSGu9OGX/LDr4xCjqlzALiMVAGK5Z/6D
 fNeSE+7SdRaj4P+URVIv3Dv3rTLjlAFP5BdN3SHGq6jBz6bl7LbgkMzkD9H8aIT/n3HCQB8SD4Dn5
 28oLpKR0K5iA0oVcBOlITTp9qVZfJynt3CvPg5UjdDSFQitXQxbPlnsEm8i8WgG8h7htKOne4Ao+P
 +HWCRmA==
X-YMail-OSG: Y9Y9xIYVM1kKWwAlRRAbGLCbkPCLKRzW_2oLcECNiyfiSPoUBXWCL7KQanKss5M
 LQ1QZT72.dQjppBftMSSS49uZkN7DLSLYt2eCIpj4h9YzaJjhGsf.LCVVKT_88Ak06nuh5CeI44p
 Iv8LcIJJGwuXjuwg3bn41N25kyo_XjTVA8kW7HPlKZjT5fyqYpa8pTmxYe_JrGw6FMNmNDdL.3XI
 pdJA.FftUAeFJ2i93yxFnGryJJRmaTI.jeeasx4YxYpxye50_hD.Ygs1_nAh.mhwY_AeOrSln9qa
 lLUuZZBjM9ASxcQzwPF77ARUO2BXS4h7iSRj1jMl6BMzonBwUJ__85V4D.xCAjmiLOwYHGjUnaky
 xadji3SXmR9Npmh6ARGpQp.yg6XaTkvcHF5Q1FVv1fij7erKbn6YH2Y6QqgG1..WBmqE12mGMwBc
 98T8xvrVtS5Ep1UDU5WT2fdSY5VxoaT8fKDTS7A9OlllKAeU2LsEuycfJ30gYdlCohvglcGJ5L4n
 7w_IO5lO7hPzeUdkH7ND8x38kjvSYS0vhPhX4a3mXBC7Sb_svHe_HvjEa_Cw1rbJqiXgkVkK0FQ_
 DbdIypcaBEKvRHNKz0lz68CoLTXVo5oN5_2wG0bn2HQVT5cqCyCGqn8qwLXaVQwbw5Q78yhv828z
 q88xJUqC0Sb1hS1XOckNbGxzzo5_L2kVzCZrsTEnFEdNbmyw_JQ30yyGRDovnc038lOIt95B8XHk
 jKCVacx8zvhiPauaXYs0Hgf3rhG6CCiGPUt2qxEBG5AkHogdc5TcP84z.jBs7OXpAoSMWYgb22Rq
 Ugqpf6TrzSkmXgRifvHoGk7V4aSuCBT2yP43rHyFvDM0sEKHrR22bpRAHhMlzqs_0C9jmF2V6c.V
 zXbBqcHCSAcqxCD7.LCAZUtioxSaRMfm1r6xfFkamEzh_bJEMe99go6F_XyMOeJu8CBjd36Fv6ms
 Kumj89uNMe0yshRqrBPlw_SJFXOSsNpn5ob6O09CLVy2kSFt562RdMh5eEDSzCfsr3fGQXXDl9vt
 Ln6qhOiO_jmAOzkr08DbQyMJL33FkW0uR9QQT0mogNiAEk9X4wDa3At9PDOWHk1hhIkN8.lTz3lo
 bIl8tx2e2.AohDh426d_lDWnFn70XCkEULrzVDcmAEOKys_iOYf5_y1_y2.s45xbrfTVM_xpJLDh
 6ZeYjjyuRn7h6XjqxXOiTjrLLkDo8JBDUmtW2VhRQZH0w3mA24B0kvtdCTp8ttmwPS7CQ2iuauuO
 7TFklz5JyJ3Pt6K0uKjBf6voT6kXOiHlLnOBnOpOT1wbPaIc7SLVXJpp9XouC55u0FzpHfj0r.Fo
 _90oEeu_onNgg9D7_UUIvGU6f30tEZB8_2T4v6udslOL9e1QHjB59jJqeg8S3WBIF1PgXRFQFhJH
 l8SxaDS4oari7ZwuKCFCxpfeXJzVro4..u.6y0IR1EFFERSjr9vsApaLCRKrI.OkWYZH5p1bjl94
 YNJ7OlZWTmsLXI0il_hB6dguS16Dvm9a8fA9DpGEB1MtgqMxYk2F5fnAJpH.43eHOBdDPuErNsFe
 pgJZcr4qJ.FgMBkFHrTj7oBjYRVlIy2yMfbMs7gzJO5qu2AekGze9ZGb5f.yOhwQNte3E_cAxdmr
 LNV3B6svNcWk09hDjin8u6F.Fai6U3fe2rwRbjo2EZrLRx0ooETfeeoNFXfbW96cApBZhvxa6tJa
 4IIiSF41ZA_0Z.ICn1dNStzoIiIHAKUiSA0wwKEik2rL1FSpyni.b5rnkraYUDMddD8pYow1s6E3
 ynpUDFfUj4mCwbYu5Liu9CbJvjzuPTN0nHRTkaWThPgPMDUpvDn9A6YwHF0uA9i8xxm6OKn6sZiz
 OpWyHrFDDtPsKvibxnorcNnvQ25UFvIJ94TdQwzoprTQzBzcXNcRkVEAoWt1WMcJK7FAp1D5FbQj
 3pFMst8poby9Jsveyo5Sp5gs.6xiFc6TBDhDZnU7LyC8Q6gkMgyyGMtnM.I54XyR0I5PrEGdVnQW
 poz8FYYU3khC6lPEpaJ2hj75CIMDpU.mk9e3.vd8Mpa1Na0JRYWwmEMJGz79QFWfBNHMvs2troTg
 dWp4ClTCKGinh6YpNZ4NJN5d3iF32wHvTNrfT1nYHFofC8IE3C5krASp1pNGedF.8ZY4HTc2.Y2.
 PdXmjjIL1O7g1o674sHdj0RUOjmE1.AxIS82OBUWrLBcw0MUQY7eqxDeFdbU46E0KFjMCtz.DSAg
 EI0PGJ8M8ivPPveF.uxjKvW82T23REfZb1fk7L9meANf_1z4BtdSERCd8R__KdgmaOkbgSzy973M
 LL_Ncudyo0IztGy9yoA0-
X-Sonic-MF: <casey@schaufler-ca.com>
X-Sonic-ID: 7f50c5de-d878-429c-9459-c3b405a6c740
Received: from sonic.gate.mail.ne1.yahoo.com by sonic313.consmr.mail.ne1.yahoo.com with HTTP; Sat, 2 Jan 2027 18:22:10 +0000
Received: by hermes--production-gq1-7c58b65db6-cxxrp (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 730160f612d9d5b2b420a40b799e9b69;
          Sat, 02 Jan 2027 18:22:04 +0000 (UTC)
Message-ID: <7fbc0a94-52ed-4dbb-b41c-fecc86654365@schaufler-ca.com>
Date: Sat, 2 Jan 2027 10:22:01 -0800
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
Subject: Re: [PATCH v2 1/2] lsm: tell filesystems if d_instantiate() reads
 inode xattrs
To: xiubo.li@clyso.com, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 ceph-devel@vger.kernel.org, linux-security-module@vger.kernel.org,
 selinux@vger.kernel.org, linux-kernel@vger.kernel.org,
 Casey Schaufler <casey@schaufler-ca.com>
References: <20270102-ceph-security-xattr-wanted-v2-0-6c0a568374c3@clyso.com>
 <20270102-ceph-security-xattr-wanted-v2-1-6c0a568374c3@clyso.com>
Content-Language: en-US
From: Casey Schaufler <casey@schaufler-ca.com>
In-Reply-To: <20270102-ceph-security-xattr-wanted-v2-1-6c0a568374c3@clyso.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 1/1/2027 8:37 PM, Xiubo Li via B4 Relay wrote:
> From: Xiubo Li <xiubo.li@clyso.com>
>
> SELinux and Smack read the label xattr of an inode in their
> d_instantiate hook.  A network filesystem can't always serve that: ceph
> calls d_splice_alias() while it handles a reply of the MDS, and a
> getxattr that has to ask the MDS from there deadlocks.  So ceph has to
> know whether an enabled LSM does this.
>
> It takes a set inode->i_security for it today, but that only says that
> some LSM has an inode blob.  blob_sizes.lbs_xattr_count doesn't answer it
> either: it counts the xattrs that LSMs add to a new inode, and EVM, which
> is always enabled if it is built in, and the BPF LSM set it without
> reading an xattr in d_instantiate().
>
> Add LSM_FLAG_INSTANTIATE_XATTR, which an LSM sets in its DEFINE_LSM(),
> and security_d_instantiate_xattr(), which returns whether an enabled LSM
> has it set.  Set it for SELinux and Smack, the only LSMs in the tree that
> read xattrs there.  The BPF LSM has a d_instantiate hook too, but it is
> not sleepable and bpf_get_dentry_xattr() is KF_SLEEPABLE, so a BPF
> program can't read an xattr in it.

I think it would be cleaner to add lbs_instantiate_xattr to the blob list,
and have SELinux and Smack set that rather than add an LSM_FLAG. The
infrastructure for dealing with it at init time is already there.

Your security_d_instantiate_xattr() would return
blob_sizes.lbs_instantiate_xattr instead of a special global.

> Suggested-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
> ---
>  include/linux/lsm_hooks.h  |  2 ++
>  include/linux/security.h   |  6 ++++++
>  security/lsm.h             |  3 +++
>  security/lsm_init.c        |  3 +++
>  security/security.c        | 18 ++++++++++++++++++
>  security/selinux/hooks.c   |  3 ++-
>  security/smack/smack_lsm.c |  3 ++-
>  7 files changed, 36 insertions(+), 2 deletions(-)
>
> diff --git a/include/linux/lsm_hooks.h b/include/linux/lsm_hooks.h
> index 13621e9e233e..02f72479a1ab 100644
> --- a/include/linux/lsm_hooks.h
> +++ b/include/linux/lsm_hooks.h
> @@ -146,6 +146,8 @@ extern void security_add_hooks(struct security_hook_list *hooks, int count,
>  
>  #define LSM_FLAG_LEGACY_MAJOR	BIT(0)
>  #define LSM_FLAG_EXCLUSIVE	BIT(1)
> +/* the LSM reads xattrs of the inode in its d_instantiate hook */
> +#define LSM_FLAG_INSTANTIATE_XATTR	BIT(2)
>  
>  enum lsm_order {
>  	LSM_ORDER_FIRST = -1,	/* This is only for capabilities. */
> diff --git a/include/linux/security.h b/include/linux/security.h
> index 40831fab5470..72c4e6187f25 100644
> --- a/include/linux/security.h
> +++ b/include/linux/security.h
> @@ -573,6 +573,7 @@ int security_sem_semctl(struct kern_ipc_perm *sma, int cmd);
>  int security_sem_semop(struct kern_ipc_perm *sma, struct sembuf *sops,
>  			unsigned nsops, int alter);
>  void security_d_instantiate(struct dentry *dentry, struct inode *inode);
> +bool security_d_instantiate_xattr(void);
>  int security_getselfattr(unsigned int attr, struct lsm_ctx __user *ctx,
>  			 u32 __user *size, u32 flags);
>  int security_setselfattr(unsigned int attr, struct lsm_ctx __user *ctx,
> @@ -1568,6 +1569,11 @@ static inline void security_d_instantiate(struct dentry *dentry,
>  					  struct inode *inode)
>  { }
>  
> +static inline bool security_d_instantiate_xattr(void)
> +{
> +	return false;
> +}
> +
>  static inline int security_getselfattr(unsigned int attr,
>  				       struct lsm_ctx __user *ctx,
>  				       size_t __user *size, u32 flags)
> diff --git a/security/lsm.h b/security/lsm.h
> index 32f808ad4335..655c95f8a97f 100644
> --- a/security/lsm.h
> +++ b/security/lsm.h
> @@ -27,6 +27,9 @@ extern const struct lsm_id *lsm_idlist[];
>  /* LSM blob configuration */
>  extern struct lsm_blob_sizes blob_sizes;
>  
> +/* An enabled LSM has LSM_FLAG_INSTANTIATE_XATTR set */
> +extern bool lsm_instantiate_xattr;
> +
>  /* LSM blob caches */
>  extern struct kmem_cache *lsm_file_cache;
>  extern struct kmem_cache *lsm_backing_file_cache;
> diff --git a/security/lsm_init.c b/security/lsm_init.c
> index 8d5ecea99c46..f194ebc65b4d 100644
> --- a/security/lsm_init.c
> +++ b/security/lsm_init.c
> @@ -286,6 +286,9 @@ static void __init lsm_prepare(struct lsm_info *lsm)
>  {
>  	struct lsm_blob_sizes *blobs = lsm->blobs;
>  
> +	if (lsm->flags & LSM_FLAG_INSTANTIATE_XATTR)
> +		lsm_instantiate_xattr = true;
> +
>  	if (!blobs)
>  		return;
>  
> diff --git a/security/security.c b/security/security.c
> index c50f833d55a6..40dc5e17630d 100644
> --- a/security/security.c
> +++ b/security/security.c
> @@ -82,6 +82,8 @@ const struct lsm_id *lsm_idlist[MAX_LSM_COUNT];
>  
>  struct lsm_blob_sizes blob_sizes;
>  
> +bool lsm_instantiate_xattr __ro_after_init;
> +
>  struct kmem_cache *lsm_file_cache;
>  struct kmem_cache *lsm_backing_file_cache;
>  struct kmem_cache *lsm_inode_cache;
> @@ -3792,6 +3794,22 @@ void security_d_instantiate(struct dentry *dentry, struct inode *inode)
>  }
>  EXPORT_SYMBOL(security_d_instantiate);
>  
> +/**
> + * security_d_instantiate_xattr() - Does d_instantiate() read inode xattrs?
> + *
> + * Tell whether an enabled LSM may read xattrs of the inode when it is called
> + * through security_d_instantiate().  A filesystem that can't serve a getxattr
> + * in the context it instantiates a dentry in can use this to find out whether
> + * it has to avoid that.
> + *
> + * Return: true if an enabled LSM reads inode xattrs there, false otherwise.
> + */
> +bool security_d_instantiate_xattr(void)
> +{
> +	return lsm_instantiate_xattr;
> +}
> +EXPORT_SYMBOL_GPL(security_d_instantiate_xattr);
> +
>  /*
>   * Please keep this in sync with it's counterpart in security/lsm_syscalls.c
>   */
> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 0ec1d1a0df78..05d1ccbd29ff 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -8105,7 +8105,8 @@ void selinux_complete_init(void)
>     all processes and objects when they are created. */
>  DEFINE_LSM(selinux) = {
>  	.id = &selinux_lsmid,
> -	.flags = LSM_FLAG_LEGACY_MAJOR | LSM_FLAG_EXCLUSIVE,
> +	.flags = LSM_FLAG_LEGACY_MAJOR | LSM_FLAG_EXCLUSIVE |
> +		 LSM_FLAG_INSTANTIATE_XATTR,
>  	.enabled = &selinux_enabled_boot,
>  	.blobs = &selinux_blob_sizes,
>  	.init = selinux_init,
> diff --git a/security/smack/smack_lsm.c b/security/smack/smack_lsm.c
> index 3a4a33568297..442fc3851e00 100644
> --- a/security/smack/smack_lsm.c
> +++ b/security/smack/smack_lsm.c
> @@ -5411,7 +5411,8 @@ int __init smack_initcall(void)
>   */
>  DEFINE_LSM(smack) = {
>  	.id = &smack_lsmid,
> -	.flags = LSM_FLAG_LEGACY_MAJOR | LSM_FLAG_EXCLUSIVE,
> +	.flags = LSM_FLAG_LEGACY_MAJOR | LSM_FLAG_EXCLUSIVE |
> +		 LSM_FLAG_INSTANTIATE_XATTR,
>  	.blobs = &smack_blob_sizes,
>  	.init = smack_init,
>  	.initcall_device = smack_initcall,
>
