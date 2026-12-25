Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B8E606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 01:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Stm4z4SC;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PB3LloHO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C127A40713;
	Fri, 25 Dec 2026 01:17:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5ozl_3FbP-N9; Fri, 25 Dec 2026 01:17:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EF11040743
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798161420;
	b=p/4A0uN+r0blSOyf/bj6nU1qkNWEkyhtASOZ9NkAnbLx9q+XuioVHyM7zqNIsJe+2NDr
	 mujKzZXH5YlsS6f0R89hTYgo9gW2kDrmAFjMp2mrO6bMq0+Ea55V0uO5AD3poEHB1fE1w
	 o4KS3N9AdUDAyOttJlzTUJltw8g3qfurFK/fiOXqrlJRmREHCgVPUzFjXCDCnGATBBbuS
	 liYZdI7PpOs6MMPG6Pq0LTK65zi7v/aR+5J17FyLCvVNInl2t1DGeANz89oe1dZS9YkM4
	 ka8p5e4i6aNJjnuyPNWCHGAZ/Rev2IFjJajsSXsLr+0RArRKsbOorJBanJPJe9WuZfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798161420;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=n5X7N2kjZrz6n2revw0EfC5tRMEBAlXQYn2GHco7Jj0=;
	b=eq1K7qcaWo+GvMkDPKYMVLHjbKDh1ADN0lMbUX1MMoUaJ9QXdnGeP5iHGtpraVgDGB6z
	 qtvNfIeMNroaxW/pFQxkydKBkfYsGWBpNyxKwcg6bAM5x/MSUSh6q8g2XqjlLTmTrGSnE
	 4gGAEv6eOOL3mBjduBa6XSbwoT5H8+ydenvj6tO4pfFduuYXXBwdUeBrog2qXZjsvf4aZ
	 v/Nmdim896Eo/LxkTnVdkvF12gX+VObVRumSbf9Ihk2pDIWqU1R+JrLvkUdmOyukQEcky
	 Fjb5XxgTwVT0pg7SQg58mzIWkJbTdPmqTt3TMo4ip7QfAB5003dzwib17LQ4mOLApqg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798161420;
	bh=n5X7N2kjZrz6n2revw0EfC5tRMEBAlXQYn2GHco7Jj0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Stm4z4SCgt2ySYLxd+EfMBwBXZY4n0r38rZGjcjpE9eFSNdcTQWSO7Mi3MgnFZQmp
	 5zIfZHVdiXkwIqvxfI7bUJwZTImgK0gu9mq95vkLAdi0X8yvp5d4zygbSMILP3tmOi
	 4anAwQSNDexpoHmxTKU/p2yIB6BDaPLVmPX0uCgGEU+Kfg3rBENVlqtWEDBJ7rIaJ/
	 HzN9ivpgfmjVyuvbVqepynjPlGlRrF4sq2wjjISt92w7+4kBshEanEJWy0Vj8k9zdX
	 eKtJU9Bn5jIiHG49qykgVYVaf5d5GB6+f+2R53af3lWhAyqToRbvBcWDTyLwWaOykg
	 iXTBFo7hto0AA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EF11040743;
	Fri, 25 Dec 2026 01:16:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B8D3FD3
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:16:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9E44F400AE
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:16:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jt7H9kPsP8FA for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 01:16:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 71AB1400A8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=wqu@suse.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=suse.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256
 header.s=google header.b=PB3LloHO
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 71AB1400A8
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:16:55 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so30132005e9.0
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 17:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1798161414; x=1798766214; darn=lists.u-boot-project.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=n5X7N2kjZrz6n2revw0EfC5tRMEBAlXQYn2GHco7Jj0=;
 b=PB3LloHONas80dO1CTbp0bphvcLRl3jK1XXvGsmGsad5n43ExcjYGuDUUCuMx9wdCd
 GUvQCM10jj+LBvlY6XNLbdioxRewcoZjidWiDO7SdyVKeDmJTcMyUqQfjklle6sL7dZ2
 UaOjrg1t0tk9Rlg/DmtkIuYwl7rbpLUXRU4W9MEAGz4MSixt/osVJFiWY2Uld4/O01HX
 1NA+DHp2LAhEU781VuBRMVKMXrfnpbCluQNE86C3iwfb5giiNQ+l/yeV1aD+VxnQ6seZ
 n3zeqsyV7uqiMGbcYYo/l4EaU8p/9gqg75LIF8/LVTt2Di5gXjt1FY6UxTQQwK9JXSIt
 IjxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798161414; x=1798766214;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n5X7N2kjZrz6n2revw0EfC5tRMEBAlXQYn2GHco7Jj0=;
 b=xUfrtkcQ1vpW07AgVqQCPznyrHLi/snYSn2CJGovXWFm5iDpLVdU34zzS8TIIKJ3uK
 iiJRqg4GuMohqtbRlVUrcEeJmtT7tzMgGHstLr/6/ybiZPNlOlHVQK/qCpXCZK0MjthK
 Q0zSa/N9Hr1Za543r3V7jtujOUo//uLsoVjUoQXhSeItZQVRQ0TYxtz7ImYCy/X2EKnu
 H7zjpiWf7+NUt/UyUDO2/iWXIG1LgqxdVbZq0bE1NLOhaMreJNqYAtMSwGWTjGInsyQ1
 h5FKlk4L/E5ayulGNmTxDt+ahADyhaLETRbiBMUaPVuY13vn0dalm+jaPJkQm14Ws66V
 Ue2g==
X-Forwarded-Encrypted: i=1;
 AL+hErHgrQ+7pAPec0ZiWi0nbWCZNkwCl39wy7nUcQYwJ+2SVgadzGcC3K6znj7GoBPdO0hOrRiTS9I=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEEhWyyiJECl5UPSlkvmz/x4ZsaUYwHU7xnqFa8jRl03cP5L1rT
 J8MGsJ7r0opcKFBuxTS3yrKxv2slYSXZIH/gWLLCIB7GF/qEEFCOlQxmOsTvLYkldrM=
X-Gm-Gg: AZFdTZeOsjTzArrDJswny0rqGrkcxuRn2jurC89cn66acDkLbEGo6sxwPosFBWnAoZe
 Hl/Uq/ZjlrQVIOetao57BfV8jYUGGWhjfxRiEfajJ0pm7CSgvEgWNxN13SRMYflo7RmN0ZxpneM
 Ugxd9u0GZ7crt1zdboaAESf9hZtQx4tHp104GwTl+IsPoi2u+7rwgjt+TyZYaZlvSamCFV8LEe1
 JFDuEz4TCE3YL2uKFQyBunRD4BstOIJGA4/wP8I3WFHi5UVrk4dRgdwoSu5s91RRtocqxhLh8RZ
 ntqW7UCXPc4jGCWHsiC7bpre8QRupTrxtUkSU5fnhoE2Uj6zoGFt0X4TYy7AbPewcTKpv6XM4mS
 jfxPp4dfrzn9HMokF01HUi5mQfZxcF5LwEp/w2WGv3sS7NhFvmMiWlW5U35NVTwtc/QOuqNCiq2
 tmBZOWqi+LcExiWcxpzNZSpGeAcv0FhSmvJsMq0IpfNk4Dbmo7FHIyqwlcuQ0K9it2NuNCu6gcN
 GyzVtjNvJnnVpNKSUnT+bNAoe9yXELkcfhjK7xQkpDPThWkJwftxfvw9iwagl+uzG52Y6v32/Jk
 OnxuV47UwhFdn6Y/NsUJpXMNvDHXKADL7TpfxZsMFu2Unwoot8xlFc5U5FOCiwP6
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a349 with SMTP id
 5b1f17b1804b1-4bdcf895608mr166319175e9.7.1798161413742; 
 Thu, 24 Dec 2026 17:16:53 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f776db4c6bsm69666015ad.44.2026.12.24.17.16.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 17:16:52 -0800 (PST)
Message-ID: <9383fd74-5adc-4c6e-98f2-63a3c26a9856@suse.com>
Date: Fri, 25 Dec 2026 11:46:47 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] fs: btrfs: limit the total number of symlinks per
 path lookup
To: Daisuke Mizobuchi <mizo@atmark-techno.com>, u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, trini@konsulko.com, linux-btrfs@vger.kernel.org
References: <20261224064209.321099-1-mizo@atmark-techno.com>
 <20261225010157.404767-1-mizo@atmark-techno.com>
 <20261225010157.404767-4-mizo@atmark-techno.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261225010157.404767-4-mizo@atmark-techno.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/25 11:31, Daisuke Mizobuchi 写道:
> U-Boot can resolve a path that Linux rejects with ELOOP when several
> path components are symlinks. btrfs_lookup_path() passes the remaining
> limit by value, so each component can use the full allowance again
> once the previous recursive lookup returns.
> 
> Share a single counter across all components and recursive calls in
> each lookup. Decrement it for every symlink followed. This matches
> how Linux applies MAXSYMLINKS and bounds the work spent following
> symlinks even when the recursion stays shallow.
> 
> Suggested-by: Qu Wenruo <wqu@suse.com>
> Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
> ---
> Changes in v2:
> - New patch to count symlinks across all path components.
> 
>   fs/btrfs/inode.c | 35 ++++++++++++++++++++++-------------
>   1 file changed, 22 insertions(+), 13 deletions(-)
> 
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index e08c51a534d..345f442dec4 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -236,14 +236,9 @@ out:
>   	return ret;
>   }
>   
> -/*
> - * Resolve a full path @filename. The start point is @ino of @root.
> - *
> - * The result will be filled into @root_ret, @ino_ret and @type_ret.
> - */
> -int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
> -			struct btrfs_root **root_ret, u64 *ino_ret,
> -			u8 *type_ret, int symlink_limit)
> +static int __btrfs_lookup_path(struct btrfs_root *root, u64 ino,
> +			       const char *filename, struct btrfs_root **root_ret,
> +			       u64 *ino_ret, u8 *type_ret, int *symlink_limit)
>   {
>   	struct btrfs_fs_info *fs_info = root->fs_info;
>   	struct btrfs_root *next_root;
> @@ -300,12 +295,12 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
>   				return PTR_ERR(next_root);
>   			root = next_root;
>   			ino = btrfs_root_dirid(&root->root_item);
> -		} else if (type == BTRFS_FT_SYMLINK && symlink_limit >= 0) {
> +		} else if (type == BTRFS_FT_SYMLINK && *symlink_limit >= 0) {
>   			/* Child inode is a symlink */
>   
>   			char *target;
>   
> -			if (symlink_limit == 0) {
> +			if (*symlink_limit == 0) {
>   				error("%s: Too much symlinks!", __func__);
>   				return -EMLINK;
>   			}
> @@ -319,9 +314,10 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
>   			}
>   			target[ret] = '\0';
>   
> -			ret = btrfs_lookup_path(root, ino, target, &next_root,
> -						&next_ino, &next_type,
> -						symlink_limit - 1);
> +			(*symlink_limit)--;
> +			ret = __btrfs_lookup_path(root, ino, target, &next_root,
> +						  &next_ino, &next_type,
> +						  symlink_limit);
>   			free(target);
>   			if (ret < 0)
>   				return ret;
> @@ -349,6 +345,19 @@ next:
>   	return ret;
>   }
>   
> +/*
> + * Resolve a full path @filename. The start point is @ino of @root.
> + *
> + * The result will be filled into @root_ret, @ino_ret and @type_ret.
> + */
> +int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
> +		      struct btrfs_root **root_ret, u64 *ino_ret,
> +		      u8 *type_ret, int symlink_limit)

I think you don't need such wrapper, as there are only 5 callers, and 
only 4 of them are real initiators.

You can modify those callers to use a local @symlink_limit, and pass the 
address into the newer btrfs_lookup_path().

Otherwise looks good to me.

Thanks,
Qu

> +{
> +	return __btrfs_lookup_path(root, ino, filename, root_ret, ino_ret,
> +				   type_ret, &symlink_limit);
> +}
> +
>   /*
>    * Read out inline extent.
>    *

