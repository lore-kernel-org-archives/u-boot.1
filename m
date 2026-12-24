Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE59606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 07:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=s3Q5CHyW;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Pk/X5Pm0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 58B0F40C84;
	Thu, 24 Dec 2026 07:54:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0XoJSrWbHuFi; Thu, 24 Dec 2026 07:54:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9C5F340C7A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098865;
	b=WjZj4zwk/ELY36th+XwmT0ztZGuqhYqHb/ZZRZFgOUCfkx5E+W4aKgOyOEieapS/LN0E
	 LpneYrElQ7kjOitr3hCkBrOOGN5Vx70xXEaStaMBUK7tvtLC3DFSzuWztc9w2z1K4GQ3R
	 FwIdjE2Pfjn9tIWDpzTI8p1VC4rUf9blbfHFLIhoZA52u13zIEemepvMqNTvVxLEnax2n
	 hCIvn/gsRW4jisxQSBddRSi9p5+WGPQ5oXKTD1Vqsb+L3w21vYIyRZBF5ttiuqtPLswF5
	 ppa22v46YCgd5W4xcN7BTzS2S/ldmGIYGa7a6moS9zTzXfIYgmWNWe/k7pCuO2R77ag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098865;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5poDaKqv9KFAQe+163HTIzRPcH/GwxBTFk+fPskYA7U=;
	b=INb0rdblUbyk4eWD/s81w0Vvf3cjfKYrI8RfVeHec+DCbL/wY60HjHR+WYNcHFyZ42ex
	 1f0w+M6HcBgUIpkXYBYnvkLB9GdL6o5VbVWFdaxI5TVmHxeJOKGAT4i9h/ZhBpR4aYcS/
	 OfZhi5qmOQtREnLolM6ajTErM/GKcyh0eBYwd4o8o+GffLCUg90RJQv1+N9n8grI5dOU0
	 MVBOcM/kjG51MEqnLOv2Go9TlJGzI39jYz837laEOvy467UJmiPZruKQF9569PcJtrqzc
	 PS042VCxgFFzrxbiTKPzuFYPbWjM7YWE5i2R5GJ1HTvFiNJK+YzBVT2FzzyqCEd73tw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798098865;
	bh=5poDaKqv9KFAQe+163HTIzRPcH/GwxBTFk+fPskYA7U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s3Q5CHyWS2Bkh6bcP2uerovnkETyvZiSXMQzZjENoeEQvwBAJcDhFYhx4Dpa2KPtE
	 16SuD2eZpKu1h38eEBmgv/kmHs1XVcrewIzlh6I+H4RMKiL2G16dWq86OyskshWUjQ
	 kOmyltluNLXeCoQxqNIObZEsgTqetq2wUUgmZUd5d12IhgeNa5AFBQ3zrjN04hxWQt
	 PbIOe6LZF2CuCHg6lc3fvEomVulgPzmdw/huH3RLgopyCAtH5jLnfQrxjeeO45dIz2
	 KXYokMAApA71m0IlZ95TE3vcYt+26BUP7AC/iVS54sI48AO0AdFA3aEsgnI1Aa37te
	 AHUkV5bWip3dA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9C5F340C7A;
	Thu, 24 Dec 2026 07:54:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A7C27D3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:54:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8DF5060B19
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:54:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nhqSF-Rolgg8 for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 07:54:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8E4AF60B16
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=wqu@suse.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=suse.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256
 header.s=google header.b=Pk/X5Pm0
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8E4AF60B16
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:54:21 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bdd71a0288so11593605e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1798098860; x=1798703660; darn=lists.u-boot-project.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5poDaKqv9KFAQe+163HTIzRPcH/GwxBTFk+fPskYA7U=;
 b=Pk/X5Pm0rRfBmSC4krWjh4P8I/q9sXKj6GzVwzTDfScOrseNr+yKoMW3kzmt55rK38
 p3mx04Fw95z5eXlHkVn9Mno8YMM0luyyrof1vi7HUfuyRsuVEmGQ1XXeWELjRshXkynn
 UJYgojOwah49lAkwROd8LsDzsGkVY7Y4sJn2TbJBF8e/+zME0viPI1ZgxxFKW2tRR/3B
 uFWXRjqcWHd6kigAsfSaN7ScVNWASdxmwtmTJbQMs43eAafMm+llyMO/nIhkUEK77JNI
 GSIUSNfyNZXeXJG0kXA9PCx1nzyi4azmv9JPCbxxIGjQHIzhyYSWMSMcvGzruwe3YaRP
 D6wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798098860; x=1798703660;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5poDaKqv9KFAQe+163HTIzRPcH/GwxBTFk+fPskYA7U=;
 b=PO6JVSYHTOT6h7AC4OkC25XTdeEfxLtEeqWrB2nMcMUQlU47G6AhQuLVVX2WsY6i7n
 B1dl5Y+l/mT/Kago/OGy2xyDQMRMJqOguvvS755WdwvbciIjfaL6JMASiTiEJeGgNm6U
 sNkr9XvjrGw1Trn8KjnVNHGDNUW0IqXpUVz42fCoBWgvu+92TfzggA15o0+6bzuzPx8k
 gtQhOPeTaAB7dw+m7FIvmiVQwP//dBnlDfy9HRgUBR0YCQCLZE4saHlsTHpT7je3SyV2
 b1qhJX084P6YTIZoKvz3bx5rF+qsZG8vS7B4bFEKku0t/eEl61GPJJWhYi4krruIg+LD
 crkw==
X-Forwarded-Encrypted: i=1;
 AL+hErFNwyPPcsAImhfBVRckXsMrBqepABaRmetrq8ItNo0Tihm0+D9Hn9PwyPnUHG8xKeARn74T+p4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHzbgiPQSldXnwHCgnN0PA9FIf3xGJ55PKEk4pMiB1mtlGdYAM1
 A13GWdFCxJxDc+yxXOo/5+ztaZHOEVlpi7YSNral+rBqTwPo9v8UhoUgdvkKTkyzK9k=
X-Gm-Gg: AZFdTZcQj4QHqFA7szvFMYzEm8G7aaoam+Li/il1/nq3tB5iwvrGEmMVXiNb6rjGIA0
 EECoMVELKcE2upC9uGbYXGDt86JZTQcEIICoXDMf1oh5/zTHH79rHNhAQNRZmhweMS+st4g64Jz
 t4EKN0inF+AdPdj6wnscKup7NZe4FK/6ylbdNVTEn3uV2gCRv/BOomFW+8HjWSNJiEXuP5fa1L4
 5mGJyaKdHsBVj0/yHpQuNUwjsXtYobH84n9+uHGXo4EE8Dn7CvOooxaUhfjLENZ2sUZdxC/VudT
 IObmhoSxYur059KEVL+oq7/RuY0qvvGUvUlc07War3Ctbmn9o2MWGD3l1IGwaE3Coz/66JU4oxn
 c7L/MgQhYTJBbN7+s6vLXa5t8GrGycFsWMW2xol8g3rvVH6PJj7o0kz5eN0hYuCxPQQMBXEK3Gn
 IDBur60kYajFR+1Ltxxg2erxfZvwqycs4aK1lP7GdT3VoS2YOi15bZcrnpd/BMT7XmYOD1LxPnY
 Uv7SdaoK1dXfhVNLaFBsQWSTTb2mg20ZuRLEpBva5XR1wJPhIoOmafWVn8qHCrURz1PuY0rGZ41
 8WHFzP9LhMuTsegPgFA1lLrnhTCBIQzmaq+Cq+xV/B0=
X-Received: by 2002:a05:600c:a114:b0:4bd:97b4:bf3c with SMTP id
 5b1f17b1804b1-4bdcce21d0dmr143609245e9.1.1798098859913; 
 Wed, 23 Dec 2026 23:54:19 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18c351sm46707699c88.3.2026.12.23.23.54.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 23:54:18 -0800 (PST)
Message-ID: <d4fde028-c722-4493-86d9-224cb07bbecb@suse.com>
Date: Thu, 24 Dec 2026 18:24:14 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] fs: btrfs: enforce the symlink recursion limit in
 btrfs_lookup_path()
To: Daisuke Mizobuchi <mizo@atmark-techno.com>, u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, trini@konsulko.com, linux-btrfs@vger.kernel.org
References: <20261224064209.321099-1-mizo@atmark-techno.com>
 <20261224064209.321099-3-mizo@atmark-techno.com>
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
In-Reply-To: <20261224064209.321099-3-mizo@atmark-techno.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/24 17:12, Daisuke Mizobuchi 写道:
> A symlink loop can exhaust the stack because btrfs_lookup_path() passes
> the same symlink limit to each recursive call. The limit therefore never
> reaches zero.
> 
> Decrement the limit on each recursive call so that the existing check
> prevents recursion beyond the depth specified by the caller.
> 
> Fixes: c921aa20c368 ("fs: btrfs: Implement btrfs_lookup_path()")
> Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>

The change itself is good, fixing a real bug.

Reviewed-by: Qu Wenruo <wqu@suse.com>


Although this exposes a behavior difference which I only noticed recently.

The @symlink_limit here is how many *level* of symlinks we can resolve 
in a lookup, meanwhile for ext4, it's how many *total* symlink resolves 
we can have during a path lookup.

I think we should follow ext4, as that's also kernel's MAXSYMLINKS 
behavior. Feel free if you want to submit a new series to address this 
problem.

Thanks,
Qu

> ---
>   fs/btrfs/inode.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index ff766e5c9a5..e08c51a534d 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -321,7 +321,7 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
>   
>   			ret = btrfs_lookup_path(root, ino, target, &next_root,
>   						&next_ino, &next_type,
> -						symlink_limit);
> +						symlink_limit - 1);
>   			free(target);
>   			if (ret < 0)
>   				return ret;

