Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A42AD606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 07:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=S9dy8ZYi;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BLENF4v7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7FE3540C45;
	Thu, 24 Dec 2026 07:42:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NwV4YpLi48Ku; Thu, 24 Dec 2026 07:42:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8666140C41
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098164;
	b=teZGFVS3+VdMCq7yumZFOu2NibMk3k4REiJsVY37p8+n3YwUdgO1zV8aEW7vqZ33xhgp
	 9SZ9h3GIOi5CNEly3UoH310cCZJoaVq93vCCQl+0p/7G0jaYxzTmrRRa6K5zwgz5vvCCO
	 KwBTgSffaJ+lfdGQqPVu5DG3PyL5qpm3FCHCDp/gc8XycAkJv579RHp1K9umxNQ/Is840
	 6Bf+EYU+JC2MKXJy6oPzdrphy1+9oBPnX7kJGTSdVtP0pMfz5rE7YtiuB6NCaJnwJg5Zx
	 Ab0/yjW3B8NrgkIrDbCfmeEWGSidvbnoaaOfeJ3rz3AFwQSgSMiUFxdRvKNg1NYbb+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098164;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XCHEwpoG89bQCQDHCQmw5OaMFBNrIUzSjldAOa97bMk=;
	b=JVYV7s4RfKENTn9Aiz64dUagRx08kjg/Dz21WOVNzc9Dyu8La99oJeSoSs/eCey5kyH8
	 hJQtRqOuZ99pk7nzixnEuB/OUvo5ZogcuTPVwz4KnQACpbXqXzhAFIsBUMBQiSBJ/X8WV
	 dMTbcUcW/QXocYYxz+RSaXjF73BYbYfYniYlqfdSDYMEucCKkiy+zPCke07wU7oTCZlBV
	 AizO7IDIZMW3i94Ci6OeenV/OjuD7SK02eb2PhrMpheWLN4s6PmbiSH1puPf1aNyZXXhp
	 tlFJ9DEfNTAh8k95npt2XizSRkTQMIY1N4Mli/MIpAK3m01XbG2nDSjTxlUOvn92VEw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798098164;
	bh=XCHEwpoG89bQCQDHCQmw5OaMFBNrIUzSjldAOa97bMk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=S9dy8ZYiKiZ16xB0EVUmbckFQTcPHgSacnudY7jXeNnjWymnXKfDTY2wmv/bt+kdk
	 TqPyghv76RURSyXD+/7aK1U3W1TV8cj6x/P4NPwo20E9cyt5e7NLqNJsRtUhTrIEDa
	 7d0gjO131hIJ+JPIcOOKC38PGf2T6+106DSPhIhHmYMp1WqwLvv2d8QlvlYuhkzX5R
	 N2usS4HNrXis5Nq9s+RmVW/vYpv5+HTjduYVs0LX6xnmvqZ+3F9HZZLvOdC12AOXQw
	 kkFnToJDmixA5NGCZniQPdSOFENtnrPCX0++ORcKFI3XUf96NkbZYtEX2Xr535/cU7
	 ZIFTeTQwdLnBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8666140C41;
	Thu, 24 Dec 2026 07:42:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 953C72F5
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:42:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7B491401F3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:42:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OVOjqasWEP_0 for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 07:42:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 6B6574008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=wqu@suse.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=suse.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256
 header.s=google header.b=BLENF4v7
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6B6574008F
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:42:41 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bdc862b885so24888135e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1798098160; x=1798702960; darn=lists.u-boot-project.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XCHEwpoG89bQCQDHCQmw5OaMFBNrIUzSjldAOa97bMk=;
 b=BLENF4v7he4cHTYn5NFN3srGAI+xYXOYMfNNT7HFhcNooaNDHUsz5GMzifl5LNBYXJ
 KwUnJ7ZQIZLA/yyv8O/ab5pM+J28FhmbzfvWgwga1aREVH1AdnZ3kUm+i1ucKaSuYF3m
 JBvXuAsD8P7bhIQBAm4px+JsVI9L0KfrXa5mSwokwAkIXy4az82g+OlnUS/cCXrTyGWC
 5TRUCvMHB2pSny9rLQIgkaCKHHgmFPBfc71EqAxnsM8U4O8xjg7DLcKpppm1AgQkaJi7
 VxTLHaacHDJ3r4/jBrlEgeSz2grgvYJheJOO2visikbHkpAFLjYAuget8eT2GheUWFdz
 buxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798098160; x=1798702960;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XCHEwpoG89bQCQDHCQmw5OaMFBNrIUzSjldAOa97bMk=;
 b=m104nlOCS1fueP1t1kQPmjf+7OvrvSgCZz2HHo6rYumxq2y8qm86YbvKmernN6kIcf
 4gOiJhuZv2qvQrRXt2LB82b8OAd+24NJm4xWdmbdrDieDWdELul4uJfV+VLk3JomSFSo
 sQwM2/F6hXu6dI+keDnHOQ7VT14bJuUDEw+1mVKqnbKXcKaIaSl9A8H739OxZ6B6dXLj
 gN2RwbpcVaIksym2WQYI09xPJmf1zNmKeW1lVZLkm0uWTkP0s4r1OdRf6RlGiZTclfqd
 7a/r+bWXr+tBpK1K1NXX0xyDmLXWK10bLhE254EeDI2mtXc2AU826r/BeMAMQcppg3Ky
 eeFA==
X-Forwarded-Encrypted: i=1;
 AL+hErFHnfK5KiWZbIMg/CCh9dxsDO7lyGwNlqxdz9sqlDgp40jGwH9uNYmGgRn9aQIY30y/pROYEqI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHXYdRYlTYCNfGOMoq69VQ+YK9JW1p2mpigJe9c/c2AdCLaVd9T
 wCSXB59ONoJBh0Ibp7IqQgJCU8ah+D60FJ5LW5Ntlh1WEPK+NqmcvTa2vBInY4HWdAk=
X-Gm-Gg: AZFdTZc1UPHm5WBEwaWvnybe+u89uLg7ggtM5UaIuf9jPJ11LmGv5Y+2OblAGmdQPo7
 JwoJuYeJQgZbtDVbAFREqDLPTbT45g4y3/Xm5rOjiZyp4vsxfWhBfzYst8CeCpP2RMzbQu0z3yp
 QqioEzyAHB30hGD6uG299BwyQNlEKJKifm9Xyx+d8ZMJKcMY0YIxU8JOyFVZ52D+voQ/4r0fmdn
 NfbhGPrgdXoNtdxnYgNNGgbVEHQ/21wjQfef9qQFzFl1S9+R+oRuECFEovn/IUZ2dOTDSgY76E3
 pmewEp9vCaVZ/2qrYUzTCdO/xvJvjve/Q354SNJZp6kfW0kxPhjLNKeNa2E8hU7ODc0CrvAQmxo
 5nmaF3UTdiOWSE0y5/Diuw4wp5tDYhqPi/IubMxXvjnhftdRgfZ1z2vymuYxGkZmXJid3SWSY8d
 +rCCSDY+PHn/GJZvgBT2T7W8GBhxF9mX56luskLmoL92hL15jn/p/eOQmhmGBj5TIoJ3DuHfH6c
 pOoRyhD/AUizsbuXS3ZJn/KwrRsVmZyp9Z6HkuzvD+jPNXXJNnufgGuB+4h7hNpwvQjYHZyO3wl
 gyG9KleriroMcncTr0fMxP2Ivf6QWhnKllx1thv5VQPBZh2R582rpIRyJGzhRxkk
X-Received: by 2002:a05:600c:5704:b0:4bd:8348:62b1 with SMTP id
 5b1f17b1804b1-4bdcf8aa300mr102570145e9.13.1798098159717; 
 Wed, 23 Dec 2026 23:42:39 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d075e9350sm13959213eec.23.2026.12.23.23.42.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 23:42:38 -0800 (PST)
Message-ID: <f70dc0af-6616-4c13-b1f0-223fefb4d20a@suse.com>
Date: Thu, 24 Dec 2026 18:12:33 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] fs: btrfs: fix memory leak in btrfs_lookup_path()
To: Daisuke Mizobuchi <mizo@atmark-techno.com>, u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, trini@konsulko.com, linux-btrfs@vger.kernel.org
References: <20261224064209.321099-1-mizo@atmark-techno.com>
 <20261224064209.321099-2-mizo@atmark-techno.com>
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
In-Reply-To: <20261224064209.321099-2-mizo@atmark-techno.com>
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



在 2026/12/24 17:12, Daisuke Mizobuchi 写道:
> Repeatedly loading a file through a symlink can exhaust the heap and
> cause subsequent reads to fail. btrfs_lookup_path() allocates a sector
> for the symlink target but only frees it if btrfs_readlink() fails.
> 
> Free the target buffer as soon as the recursive lookup returns, whether
> it succeeds or fails.
> 
> Fixes: c921aa20c368 ("fs: btrfs: Implement btrfs_lookup_path()")
> Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
>   fs/btrfs/inode.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 53f1059e1ef..ff766e5c9a5 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -322,6 +322,7 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
>   			ret = btrfs_lookup_path(root, ino, target, &next_root,
>   						&next_ino, &next_type,
>   						symlink_limit);
> +			free(target);
>   			if (ret < 0)
>   				return ret;
>   			root = next_root;

