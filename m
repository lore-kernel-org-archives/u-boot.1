Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E51606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 23:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AvivQMb3;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=coewRojU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F0826605C7;
	Thu, 24 Dec 2026 23:37:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ysIddHtI8I_b; Thu, 24 Dec 2026 23:37:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0A3906066D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798155469;
	b=CGpOz1jb05Wm2MkIXBpYUZqDkxiVKgIqPF3hcE5/CKR3/cp4s8nFpb94zRxmBF8pdeOe
	 aclTns3OceiMM6adbxgG7B4niqBG2DmmRvTqjzJUPdZMtRsPXQhlcp5J7gg/f1PeIdWQx
	 ZrMVnQ3aAV+gQeytRGiGpYILPBQPODXYqS2/MSpc/6BsCyFighWsqKQdjQ+5a97J6M7ql
	 JgoSSXyZMPaF/mWWEUL7dkQTeu2cThVza3DvuEQka5Qd80c/0AOZvmGOybSGsqm8JIKp2
	 tnb2e9qihoBGTs2xJz6+yYGrtKhpgvoRAHxYKNyUghWset8qv7zKx01fb3Z42wyap/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798155469;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=31lmf4LUl5t4uiRntJBMT2mcpmGrcQ5/HDOA9f7ungk=;
	b=UeYflTUxuzvLNGmROYxTDbfahvoZ2TJtgZVYjkFdNgJ52enfRzOEaSjpO4zrFt23/Cwz
	 maUEpfS6/XJ/iNpYLOXrI3CfBTOxUeWqiqR3EbR6IK/QDh1LvTeBEKsK9vqEUwMBk45h7
	 0i9WXDo9f49ryLVzq9ekeczhPg8VQJnGBEsEwi6itdCxOQxMOgYbmEpuLg3EOVJnQyfjX
	 2ESQoTEkv+ud6d17rx4hjipw4Zai0FqD+kXiagW7y6jFBPra73qniIjVts84YGhZMwUbO
	 EqeqgD+yqquCls7gCcfHpWXG+AWGhcKS27jPb627s/sQhYS3dT6ugYt0Dm8lUSWc/mQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798155469;
	bh=31lmf4LUl5t4uiRntJBMT2mcpmGrcQ5/HDOA9f7ungk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AvivQMb3IwnxGBFe0TUJESmwcgDivx4OibCoq9Ao2yb6ayldx1M8/7tNqRiffyjJm
	 rGUYcOdLGNDuKpf9LSg0ifAEzM+n69Pz2nhmRPXk0w2rZwlnrJomfOhd62pJI0izPI
	 SEJAsKLzvUnDjArSSoAbu8VX0y+9Rpx2/oVwwdUeaQ4v9zUixAgM0hGjwmdAooueKK
	 uUrBhH5wX55RtbPDFViteqH4HRkGrEjGmKekXIN4I6nRnL4pDLZw9MS5LIPzGhSV+b
	 +VMvQ26agjoIRaNnhveQQ1UKKn0awTCEVYgDYypD0JvkXixqU3d49ab/DoZy6L0cB7
	 K1rxNtgZtwXnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0A3906066D;
	Thu, 24 Dec 2026 23:37:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 255C33C4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 23:37:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 22EE3400AF
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 23:37:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tm2nx8V-8w1E for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 23:37:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 4072E400AE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::333; helo=mail-ot1-x333.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=coewRojU
Received: from mail-ot1-x333.google.com (mail-ot1-x333.google.com
 [IPv6:2607:f8b0:4864:20::333])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4072E400AE
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 23:37:44 +0000 (UTC)
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-86288992de5so2379357a34.1
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 15:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798155464; x=1798760264;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=31lmf4LUl5t4uiRntJBMT2mcpmGrcQ5/HDOA9f7ungk=;
 b=coewRojUqN3oevFzzP3rGOR6gYEVoC+0Pg+018KfuNhSRsgRiXqRA2n4wVMAj0mbkx
 8T3UyP2GJxaTvCt0JjdUcI9n4E7/7jwhNQEb2ESRv046CtmYqZ2BbC1bDAdlWmBOIc7K
 WTO/wktUF6bu3bys9mX1boxOUwnOPFcKObbgY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798155464; x=1798760264;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=31lmf4LUl5t4uiRntJBMT2mcpmGrcQ5/HDOA9f7ungk=;
 b=SoMWEvn6JnViggumP/q6ytFdi8K5PIUY1VrtjxWqlbmQI1wCwGJlA0n9Y/hEBr9mmr
 QUCdXVmJ8eB8qD8Qcga5kvS3n4umP3JTrt5yg9bRCPiK/LkSu1jNWIRsnxu9bm6W3uXp
 kOMHrWj99bTulBL3iU1PXc9EBHd5btWP5x0A96jfCIevknkUxc89DvUzzV8ZkpFD/agk
 SNq8vtXnVRjn+v0X1bInd4VIMzzHCTjzCLRqkBR+tyyPwKj/ZcAuQsWwhmFlAMMqdI8g
 +3xMnZkk6WUkqdn44NZgcU20237ycwtves5fNelz89JWJHm3ve8p46/o8fdxS3l/p4It
 K+/w==
X-Gm-Message-State: AB4q+uEY8Dv1qEHTdQL+DTGv9+uQwxgpBBJyZoZXD7XNNkUJdrXEEmye
 FPFIH+TvlPKsW//G88JbPpKmlU1nsKdKRt97ODxg2HsG90BgzDQCfMKQxe36UvZhEWU=
X-Gm-Gg: AZFdTZenkYcvh2IfUA3IcE0Qmqqr+P3379GVn5NP27w+gKQ2gJc4GvjEVNKqBcj+k9V
 91wejYcCYDLdcXOryf5rOXPHMf/q6dpopNg5zUL5HMr70ULk0TD4nmFGR14S+weSqZpaD2MpjsQ
 8FlOyJ7BGKNgo7d4C/8hfqnUZWKb9T1vtjMamta9cEsUNDJn3gZc5zc0I4h9u3qZfyHw+EzKUTI
 i4VFrnaWvnwX8KO2pgGjqtkkUHj/CYEGAIXL/5MeKIF8gkoQR10RPl25nLHFCDr8UVHZq/0RoZV
 nQMRWAdKpn2xRednnhY9XD3RoTFJ9M3bmlg2CsVz5pxv95cDdwOkboltRkfYcGMyHnVXoywVesn
 VoSWCfBqx/7PZAT6pKhpsgDeHXTIToYvxUWkngSuHZCaAT3jZee9alLGUSLBgbrgSOp26ZFudl9
 R0gny8yurxtnMFWT1UM6GxzOzyIDYvoanQOkaIvx7qsRH6Q44Z52IvTXb4JZmckRMcFapE/vBFY
 GMl2710P0U8QHwvpvPhoQpl5tgB68NMmTbswms6pR1ZHnVlLgXwSBaPQqCmv8ZkP5F72YD+YtdT
 2jFyaL2sYFGZwJrG7j1SJKOd0sOuxB7YuP9IZPz1XVIcepvw97d+LtSnfwB1qTvS8UhpwFqLnBf
 rCCJH+S90xDZB+N6W4FQ6JZzxjd60rXqPFPx4Se/FGVs7i4gnxfJ2jI6YQcq1kp0k4O7LvIu5Ny
 3qNPbOMlV8+PYo+CoAd6h2O/qBSqM3nG+VNnP+h6nnNyVQUOtTRhA=
X-Received: by 2002:a05:6830:4427:b0:864:4bad:2e7d with SMTP id
 46e09a7af769-8668404d869mr7277593a34.16.1798155463857; 
 Thu, 24 Dec 2026 15:37:43 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8665c53ca2bsm15385703a34.25.2026.12.24.15.37.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 15:37:43 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Jerome Forissier <jerome.forissier@arm.com>
Cc: u-boot@lists.u-boot-project.org, nd@arm.com
In-Reply-To: <d209239f-b8db-4f8f-8d0e-41214907cb7e@arm.com>
References: <d209239f-b8db-4f8f-8d0e-41214907cb7e@arm.com>
Subject: Re: [GIT PULL] Please pull net-20261224 into main
Message-Id: <179815546291.2163974.9740857195260898686.b4-ty@konsulko.com>
Date: Thu, 24 Dec 2026 17:37:42 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 24 Dec 2026 13:30:32 +0100, Jerome Forissier wrote:

> The following changes since commit 904d52b8cc8ae5e7983fc2a328a1fde200702c93:
> 
>   Prepare v2027.01-rc5 (2026-12-21 16:38:10 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.u-boot-project.org/u-boot/custodians/u-boot-net tags/net-20261224
> 
> [...]

Merged into u-boot/main, thanks!

-- 
Tom


