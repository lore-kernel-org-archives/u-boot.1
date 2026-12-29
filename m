Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07409606A335
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 15:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qDY972/0;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=IM/hznvI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D17E380DF5;
	Tue, 29 Dec 2026 15:27:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FwZzlmS_R_Wu; Tue, 29 Dec 2026 15:27:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BE56A80D9D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798558071;
	b=kLlvx2y4xjLdpdyIwguySEWPZNGcT9UR/sCm84YRwun8PifKzL0ArMSHB0jo9CekfrOD
	 fWhL6xrew0XU7DGx9PYP/w9ei7JuiOtjQvZM7SiCrg1kvafsGfIpjz6x5eye6GSY5coUL
	 oPdlXJtQkmwdkyiC1LNlBlhszCETCPLZa2PIngW5z0+QElKxQucJF5F8RLdXpXWnY64D3
	 4BSNJoFEFIBpCfkWa9pglSg+lpFbbXq4hOQBCnuqnrIVtIYDwhOPttndEZo9b/RGzYzm3
	 TJf0+eDKCTrRexwcphzYQ2YFtDtpvUPFz5NiN88XjpINBeOPODeb2LLa6VtJJSae5eQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798558071;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=yfgqxNomMYrTcVcxFe+1VeN82rUfCrgKhGEfMP9zWR8=;
	b=Q2aIisvqXwlXFJQCaKy2GRKO17GF/0pe6s6QoQmdv1dkdYB1qsUWt/2G7q+n47hKKttY
	 X/74t79922cqYceuDhEIHLDX5X9qaJDJERlpJYtuVlRhFJ4g0TyvJlfOvZtVpYffAJCyf
	 osm2JLMk3+Uk+s1j5ChbKORudCVi7gMbvz56Mt7MpUpti6U+7MuO0+v1ZzbyHTE8U0c1Q
	 Z/LT6KQI0U670LfL6yuY2tsMTa4i2i3V04iX3OCclSqsdMhBV+MZ+yhndmhqX0POOJkpE
	 FIVo8nqrXUQgUscJ9j5KbCHWAIyN/hwwedRSoz4aiAPLz5SD9q7VTEu2h0JNj1ZEPCA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798558071;
	bh=yfgqxNomMYrTcVcxFe+1VeN82rUfCrgKhGEfMP9zWR8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qDY972/0v2cttlDLqjqBRiq9kO+wvS4OcI+LjVLhenjUqD8YTuhB6blwj97NPtj7L
	 cduYtOsiC2JVjNxA/zeGvIX4KWo1W2v0QktQ9CRjt1EllmpPXd6I0Q/677wykSxlBt
	 yM6QgaEaKTyAN7knmFT6Bbzi1hwEN46hpCKFMtBH7OYRfUx2AU7Vb4xooNYiafbIT8
	 N6+Wgcvf2g69GIM9F1EKv4bApRnrxzoMXKWGeEwaZu4+HpsbHxgrCAQhZRxSwTH8Jj
	 lDSMBn3QSjYGRLjBXKsLZCW0Y1jRQG4MPPckJAqESTKjHw1pI+rEV3fxmRI0L9W7DX
	 u8GuID7bJ88HQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE56A80D9D;
	Tue, 29 Dec 2026 15:27:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C6ED849E
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B865F6070D
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vM9GHh2fN4t2 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 15:27:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DDD21606ED
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::331; helo=mail-ot1-x331.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=IM/hznvI
Received: from mail-ot1-x331.google.com (mail-ot1-x331.google.com
 [IPv6:2607:f8b0:4864:20::331])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DDD21606ED
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:43 +0000 (UTC)
Received: by mail-ot1-x331.google.com with SMTP id
 46e09a7af769-868794f0d31so159937a34.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 07:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798558063; x=1799162863;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yfgqxNomMYrTcVcxFe+1VeN82rUfCrgKhGEfMP9zWR8=;
 b=IM/hznvIFJ85M2pzu7KjIvTC/b+85gEuQLDEbs2hfi976HMPoburfuXqBBWfBYbSm0
 9fAhWcja38Ue75eJiI2nHkOVqa+8jMsgoul70w+UOijN0vVZl8ULhXuweaNPO+vD3W/0
 3acTtE/qYE0wb9oU1u/1FTNqrMWLYJkhxUv6k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798558063; x=1799162863;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yfgqxNomMYrTcVcxFe+1VeN82rUfCrgKhGEfMP9zWR8=;
 b=Bt9vMMt24TkbGrA6b2lLnK2ixy/AQMdjtK8VtkCZAEzpU3t4hU/UG/CbmuyJ5HfHg5
 BxYpsePyes2YuB4VIj29OY8g4urqhcD5WlxieMoYNbK2HUJm8kEG3CzlRYzgP1dYdWI/
 Q/Y0vN0FZmqJ8THAHeynbAGFDC1broQxBWiURCSlN/FdAJfSAF6LelW+nKvt3wT3VVf/
 JqAhL6393West3pINzHK6PYMkDG0AUY3AOEdJNX7LXbrJm8FW8Xyabd/kuHo0WLkM+K1
 x1LNKQnFTOXU3RJdW+qbHFPG0On1TrmFj5RrQGmo0H2+YSLu/sFosHKECbDMdOrNgHE2
 grGw==
X-Gm-Message-State: AB4q+uHjeM/DyXV51hUwEJM5etWHLO7fAMnQQyvB7YZpbP23oRdCndua
 KndvmSfEC/fy1za5d/l6EgePQpS7utu1CLm7Ai48JVvaLRWbG8ZE4/pvYoqelvy2qvpm5BZPtHs
 sn7hNvn/Pmw==
X-Gm-Gg: AZFdTZf8AP3Zsb9ARJ1WohqKtDcfZPiXUM0d1X6dQMlNX+g1ZkMBd3sK+7T4X5p7rqV
 jdD/zd3laDT5sxpMA+9PP5IsvqBSbzXUESi8TyOQuEP3ISB81EahO5amO2w2y6SuIyug2zPt7y9
 MA8Vp12dORQtD6PRmTYPi24lKb89qSBeNJsdfMAAjCi+Po+SNranpbhYzln8i+UYb6/3EhfrjK1
 iOfbiRLj9oOlyTvetRbu+IHGuXEDz/yELLCOMUoQXHUeG1uR9Eu9JjDZpuU8ztRPi0q3EfBAmoG
 EqkOx5rzc62hj39FwXFwKG6Iqp+sxoIc14npMy0jwInh1tiRsc/EVODMcIN7oGgQtN9u4AkYtC6
 om+vX4DPSOvX8GHGbM3dpkPLlKegfOKkLwl1TKTBottqVbVLM7qE1IsobZFYVpI55btHu72O9c7
 J2anXFM7vFut7pXyniFeSWKT99V4aRlqD/+yIxfQj1kRnPNB3Kuw+U2zrgL+T4hTV8NK4wXLaHk
 StGLGPokMq8/vrxR/9cDr1C3ZdC8ZM/Y+sSNP/zsWyP1Im11pG+yhLIU2ainbyyxHJ5fnLfaOBa
 NjmVCAnjM662GptZR1ou1RRSZipfLNevj5rtuwT0AU6l5Zoa/FDFs/11qV8zOblL5Khiyq3Z1pj
 Hwu+K9aWYSXEK+f7rJ+VN0fKogkUs4K37FbrnXrL0ixwUCVYwc8IADXkutFebms2EeE/jJgV4Gp
 0SpnNab862nOMhE/bJXM7P1rRcmBdjXM5ArmfnGejdXLSX0rvC6CQ=
X-Received: by 2002:a05:6820:859c:10b0:71a:fa06:4dd7 with SMTP id
 006d021491bc7-73ac3c21993mr12910058eaf.28.1798558062807; 
 Tue, 29 Dec 2026 07:27:42 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e6b8164fcsm23129774eaf.13.2026.12.29.07.27.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:27:42 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, ryan_chen@aspeedtech.com, 
 chiawei_wang@aspeedtech.com, Cosmo Chou <chou.cosmo@gmail.com>
Cc: BMC-SW@aspeedtech.com, joel@jms.id.au, ilias.apalodimas@linaro.org, 
 tim609@andestech.com, leo.liang@sifive.com, me@ziyao.cc, 
 cosmo.chou@quantatw.com
In-Reply-To: <20261214060659.630228-1-cosmo.chou@quantatw.com>
References: <20261214060659.630228-1-cosmo.chou@quantatw.com>
Subject: Re: [PATCH] ram: aspeed: ast2700: fix the DRAM size with ECC enabled
Message-Id: <179855806190.3959964.14618331301257444000.b4-ty@konsulko.com>
Date: Tue, 29 Dec 2026 09:27:41 -0600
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 14:06:59 +0800, Cosmo Chou wrote:

> When the boot MCU enables ECC, the check bytes are stored above the
> protected range programmed in ecc_addr_range, but the driver still
> reports the DRAM size minus the VGA memory, so U-Boot and Linux use
> the check byte area as normal memory.
> 
> Report the protected range instead, which already excludes the VGA
> memory, and skip the size detection. Align it down to 1 MiB, as it is
> only 16-byte aligned.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] ram: aspeed: ast2700: fix the DRAM size with ECC enabled
      commit: 4a886c82eee4ea1523bb5de13b2aea77ea3391ef
-- 
Tom


