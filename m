Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78EE606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 20:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lF9g823O;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bMoJKtCE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4EDA7405BF;
	Sat, 26 Dec 2026 20:42:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nKCNFvNMSKBG; Sat, 26 Dec 2026 20:42:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6EFCE4059C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798317757;
	b=nBdbmFEx4WS48ekxsSWMyS06FD1bSBoNFKUtJ9/H4yyJLyLqz64GUmH2uOaGYeneaEnk
	 U77B5gsOsoRWjoYrv6ssfjaTTM3BxnrEtc2NegQNXPS3MVBheoSz/H2n727YUH5PZOBFB
	 PWb+Uooum6wVJgEeKf4P/XOXILFJTrHKGFBGYf3TZl8VC6yLOvEP9jKvEDK/NvFViq1uV
	 ANOViX2ReGk5MNykFvt1Lt/hLzQ1zSfFQYyIib17b1iWXfYfLrt0UEqQW+BZsjLtL98ct
	 kBXREYFSx3d18UcHmWYa4b6vVxgQi3te+b85H9Rs6dzhcUcCxO3216yz+x/rMzQxBXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798317757;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9oj11go6u3djO3L52BrZrL33yFpyVjNji1tlumvY7ak=;
	b=NE4aSm7Dq9WlQqJAzSb1yfAiHz1p6caRAHrtziLcJvbpgbpjdSp3Wk9EjE1d3BXiAtd/
	 te091meWKOhPlwERIHeHRx7udPffmrAdJiY8dHyjL+gPUO6g+qzGzuKtH/AblknjgzDKJ
	 zGN8kMd6UCso6APXbyjndk9MiRKB2LjIoG7KcxRHqPk6K+8NXwJppJBDCyztRG01F+QyP
	 IZQNXjLjur5OTuZgWxKvlQ6Jb0434YsN0mGCEiOQl+1xeX/9Uk6Ny6fdrclmieXA7G8DM
	 hmi94owzFDJuG/f1otlcSYFUs3hTAtQBs5HTWFxOkUgLzHljUSO5TdNKOmqsKsI7s1w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798317757;
	bh=9oj11go6u3djO3L52BrZrL33yFpyVjNji1tlumvY7ak=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lF9g823OOlMeLotOWMK8hGe5P1L2iPezqxGMatujQv/FwLyHLwRf2cg2BMdCgTUnm
	 bGuTbz+Y0YuUuFdOlQUF1iIpyEYmz9RBO3787Ua7K/lpSe8FHT3t6yQVpQoDuldlye
	 SOpSD8cGpqM6Bp/HBJ8QcoDLzBpYtmIVSa52LfNB2Z0AwvwR/lgVO5m9TifNZzb/Tc
	 vDMdXO9/jiZEaCFtNZW0KK5WqtGV8KyeNuK/PGN9J7biJtFN2y4suwPCSRx60b/Rz1
	 3diBd4w2YGiVubieLdabfhdHuzF0Uq73n6Kye+/oZ4c4JZ3V3En6p6dZLY3T7CEfaK
	 rXFYQaJ/oMFUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6EFCE4059C;
	Sat, 26 Dec 2026 20:42:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9839C2F5
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 20:42:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 89B5880AD1
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 20:42:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TfjZCMIM-hc7 for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 20:42:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5B77D80AA6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=wqu@suse.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=suse.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256
 header.s=google header.b=bMoJKtCE
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5B77D80AA6
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 20:42:34 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so24962205e9.3
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 12:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1798317753; x=1798922553; darn=lists.u-boot-project.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9oj11go6u3djO3L52BrZrL33yFpyVjNji1tlumvY7ak=;
 b=bMoJKtCEmm1TYQWw3Bo7xWeG7lWOvA60rY5oR3tiAjzfGiGQUpNtH5udDM4yoxNSCy
 LlxHW/SHg/XAwCjBACXCqCUOWG3Pnpn3K6WVVSAjitE9rMyIGSY1+IdO8IInDiIbj1nt
 3c+KQrRwAioUNxKT3xTTxDNotGLZQR8mgvfiZDuWanRj8LNjRvt60E+g4jp5EnwR053c
 PMCxpmW6XowPhrj4BD/XfSAUvosuBXL3ebQT9ECp6ysfsGmY8htgGYxQ5F52ALPsWAVt
 UKuhTPZ3dQ7Ejxwz2a9NwDGtpdaHDM8upceC3bO2+CheaBmsHZ+U0OuIaCVutu8nMlLF
 0MvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798317753; x=1798922553;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9oj11go6u3djO3L52BrZrL33yFpyVjNji1tlumvY7ak=;
 b=zgQ+v7C0AoKRNcEBVGtN6IbrcvKU6wUBSyXPorLsQrbWlqxttiyWH3MM2D9EMfX1Cg
 jlnb+AlKAab+0sf3E+FkRe9nvpo3UpqH14LO9C3Uiy1PIDiBpsDwnd6oVHM2tc54u12v
 XTE8yZaMOaX+eOAu+U/Qz8TGLZ8W/Yu0NHlpHDdjKE1WhpkY3Tdg48QSOwN5x4yjyaJM
 azy7yyLX+MNSUS0qd9pb4XNRVrOlGZl4d839XT0MmQTqOmVYy4Imn+ICSiiaWiu6t3C4
 N7JxvFGPWPS1QRPByoaBg1+Bw6onbpYkFMy5LdRVtIi+S39VYTNrcmCxNTwbm+aerJFR
 Lvzg==
X-Gm-Message-State: AB4q+uFI2nrIL8aejfVL075+VOj4tbkEDEUsngFhdlO4KzrD5oN6R7ak
 UgzIwUe84QXHupEyoFVMF8pD985FCIzaYz6mMHRpsehTIMFyZ4e0CWXLsKvTQ4X6esE=
X-Gm-Gg: AZFdTZfhSCogfMTLUhylmzjDZr5ZZN8w4jKdelldMmFnrA0W7DhZDMOGNGoZDTz7NN+
 yka0XNkMVDhgfbx1aXL6ICRHEOSgXwSfgwv4+XJZ9XD60q9dKlCTaMEX7SBfnTtEBHNVKfs1uYQ
 hVO0yXTVUNTUY0GTBUGcBe/IHlXU7aMlxyZ46MiMGxbfiAWVn0b2vI1o+n4BH1iUDaLKEPPqO+L
 2o7TmjtxIFBNNCnSkuvSJCIgiHd5TrWmtVdP2PnfyMm/94+IgQ/EsngMTZkUpUr5XMin2Yv5q46
 Fv4O+gskLgTuXsxK6w4I3xkamwFH57zKhySsJlynAgYM7m7bfA9YHn7MUIS2GWy+coDTVt3cmpU
 W/v655HyQLrbcH4A0hDpgWRcDwDtfS+3B6g5cWSWa8h/Dqa+Js10slWpmnsN5WjW2yBY1aGrATp
 IWkY2BDlG8wuRYAItzwBO1e8c7o1Dpyi2wduI5rwO/CeB3FHAgkHHNDYy1bhJQ0vcqvj7bVeRjR
 VWyZ77EPZPcGvmky7GbDqZHSmxelZmgi1bck4LRqbWhSx71GuiqwDIxrYkSOEMTns7ByobiAv86
 bMa/3JJTh32mGpqDllVrmQRlv9Ov3RBY5Q1C5Dd6S6U=
X-Received: by 2002:a05:600c:e552:b0:4bd:d2be:c881 with SMTP id
 5b1f17b1804b1-4bdd2becdc3mr190851525e9.0.1798317752628; 
 Sat, 26 Dec 2026 12:42:32 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38adaa0ad4fsm51310422eec.15.2026.12.26.12.42.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 26 Dec 2026 12:42:31 -0800 (PST)
Message-ID: <706dba14-cd73-4488-8950-13055f9e90fb@suse.com>
Date: Sun, 27 Dec 2026 07:12:25 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] fs: btrfs: limit the total number of symlinks per
 path lookup
To: Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 Daisuke Mizobuchi <mizo@atmark-techno.com>
Cc: u-boot@lists.u-boot-project.org, kabel@kernel.org, trini@konsulko.com,
 linux-btrfs@vger.kernel.org
References: <20261224064209.321099-1-mizo@atmark-techno.com>
 <20261225010157.404767-1-mizo@atmark-techno.com>
 <20261225010157.404767-4-mizo@atmark-techno.com>
 <9383fd74-5adc-4c6e-98f2-63a3c26a9856@suse.com>
 <CAC928HZdR7xCwqp3S8tgttG=DG=5MPHcHZA8W=WFf0C2e5E1AQ@mail.gmail.com>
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
In-Reply-To: <CAC928HZdR7xCwqp3S8tgttG=DG=5MPHcHZA8W=WFf0C2e5E1AQ@mail.gmail.com>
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



在 2026/12/26 21:26, Massimo Pegorer 写道:
> Hi,
> 
> Il giorno ven 25 dic 2026 alle ore 02:17 Qu Wenruo ha scritto:
>> 在 2026/12/25 11:31, Daisuke Mizobuchi 写道:
>>> U-Boot can resolve a path that Linux rejects with ELOOP when several
>>> path components are symlinks. btrfs_lookup_path() passes the remaining
>>> limit by value, so each component can use the full allowance again
>>> once the previous recursive lookup returns.
>>>
>>> Share a single counter across all components and recursive calls in
>>> each lookup. Decrement it for every symlink followed. This matches
>>> how Linux applies MAXSYMLINKS and bounds the work spent following
>>> symlinks even when the recursion stays shallow.
>>>
>>> Suggested-by: Qu Wenruo <wqu@suse.com>
>>> Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
>>> ---
>>> Changes in v2:
>>> - New patch to count symlinks across all path components.
>>>
>>>    fs/btrfs/inode.c | 35 ++++++++++++++++++++++-------------
>>>    1 file changed, 22 insertions(+), 13 deletions(-)
>>>
>>> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
>>> index e08c51a534d..345f442dec4 100644
>>> --- a/fs/btrfs/inode.c
>>> +++ b/fs/btrfs/inode.c
>>> @@ -236,14 +236,9 @@ out:
>>>        return ret;
>>>    }
>>>
>>> -/*
>>> - * Resolve a full path @filename. The start point is @ino of @root.
>>> - *
>>> - * The result will be filled into @root_ret, @ino_ret and @type_ret.
>>> - */
>>> -int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
>>> -                     struct btrfs_root **root_ret, u64 *ino_ret,
>>> -                     u8 *type_ret, int symlink_limit)
>>> +static int __btrfs_lookup_path(struct btrfs_root *root, u64 ino,
>>> +                            const char *filename, struct btrfs_root **root_ret,
>>> +                            u64 *ino_ret, u8 *type_ret, int *symlink_limit)
>>>    {
>>>        struct btrfs_fs_info *fs_info = root->fs_info;
>>>        struct btrfs_root *next_root;
>>> @@ -300,12 +295,12 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
>>>                                return PTR_ERR(next_root);
>>>                        root = next_root;
>>>                        ino = btrfs_root_dirid(&root->root_item);
>>> -             } else if (type == BTRFS_FT_SYMLINK && symlink_limit >= 0) {
>>> +             } else if (type == BTRFS_FT_SYMLINK && *symlink_limit >= 0) {
>>>                        /* Child inode is a symlink */
>>>
>>>                        char *target;
>>>
>>> -                     if (symlink_limit == 0) {
>>> +                     if (*symlink_limit == 0) {
>>>                                error("%s: Too much symlinks!", __func__);
>>>                                return -EMLINK;
>>>                        }
>>> @@ -319,9 +314,10 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
>>>                        }
>>>                        target[ret] = '\0';
>>>
>>> -                     ret = btrfs_lookup_path(root, ino, target, &next_root,
>>> -                                             &next_ino, &next_type,
>>> -                                             symlink_limit - 1);
>>> +                     (*symlink_limit)--;
>>> +                     ret = __btrfs_lookup_path(root, ino, target, &next_root,
>>> +                                               &next_ino, &next_type,
>>> +                                               symlink_limit);
>>>                        free(target);
>>>                        if (ret < 0)
>>>                                return ret;
>>> @@ -349,6 +345,19 @@ next:
>>>        return ret;
>>>    }
>>>
>>> +/*
>>> + * Resolve a full path @filename. The start point is @ino of @root.
>>> + *
>>> + * The result will be filled into @root_ret, @ino_ret and @type_ret.
>>> + */
>>> +int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
>>> +                   struct btrfs_root **root_ret, u64 *ino_ret,
>>> +                   u8 *type_ret, int symlink_limit)
>>
>> I think you don't need such wrapper, as there are only 5 callers, and
>> only 4 of them are real initiators.
> 
> The effective initiator is the first non-recursive call to btrfs_lookup_path(),
> and considering that all non-recursive calls to btrfs_lookup_path() use the same
> constant values for the second (ino) and seventh (symlink_limit) arguments, I
> would drop them from the btrfs_lookup_path() prototype and move them to the
> wrapper, thereby keeping it instead. Something like:
> 
> int btrfs_lookup_path(struct btrfs_root *root, const char *filename,
>          struct btrfs_root **root_ret, u64 *ino_ret, u8 *type_ret)
> {
>          int symlink_limit = 40;
>          return __btrfs_lookup_path(root, BTRFS_FIRST_FREE_OBJECTID,
>                  filename, root_ret, ino_ret, type_ret, &symlink_limit);
> }
> 
> This makes the interface tighter but tailored to current use cases. If new ones
> arise, it can be expanded as needed later on. What do you think?

There is already v2 moving the symlink_limit declared in the callers.

And v2 is already reviewed.

Thanks,
Qu
> 
> Regards,
> Massimo
> 
>>
>> You can modify those callers to use a local @symlink_limit, and pass the
>> address into the newer btrfs_lookup_path().
>>
>> Otherwise looks good to me.
>>
>> Thanks,
>> Qu
>>
>>> +{
>>> +     return __btrfs_lookup_path(root, ino, filename, root_ret, ino_ret,
>>> +                                type_ret, &symlink_limit);
>>> +}
>>> +
>>>    /*
>>>     * Read out inline extent.
>>>     *
>>

