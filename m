Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D790606A322
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fb7br+ye;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tKlS/m5w
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3F1B040FF5;
	Wed, 16 Dec 2026 15:20:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XoswTERsKUq0; Wed, 16 Dec 2026 15:20:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5D9DC40FD4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797434452;
	b=sD+i4jo1EI8/xiQ/9E5DoWydjz6kAAXOTN7IvvS+i5T0pVlUNteudIFbQwmP4qts7JlK
	 fRZCqd2CbnW2c9mJSo0+Hnf81aRSXwHfqG7agM7H2ulwBcPyvnYpeQsmtKXs51TrY59Ud
	 SJ2j7qHyAGdCOqcKY3eSBNquWvRIZQ5AmUNIbZ6faKWic11A4hpfI5G478/YXS/1kSpmJ
	 0DCGGqGMoOzxb1omiBKHhuvJLC9KqdwoAwjDNKdYtqhm87kGbr4D/2bTaDGeCO06Wh+pO
	 CnQo2ky3vahdKNou0FC1KTgpCCbtCbB33XViLcRwviIRLLX3fBHup8Y7gvfTMLNFsZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797434452;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QKtcOx/3jKVVIPEoJjCE8QmOT9OdFkZByDOKQbfRQZY=;
	b=b7zl/kGt/fRghy3N2sxds84RCeWrJgXHrYS9fqXUEFK7CMFeawqsuDaNKwYIsUx9RI2P
	 2dG7JlSiCE+5Nk9koIQrq58OW55Wmu6v9eF71grOWjiy4arBgLdNPSlHt6+D5mW6MwVsv
	 DpRv+T3XyRDUyyrVdpOjxKMnrLIQCujauUvc0+Wn00oLA2m3Q4X5R6RghsSugd2zF2TFy
	 +LzRAuXlF6FNLLQgZP7yBxG6DtHCh52YMltmw8sfpRt8JZxdbcvzY3rQDMKleuoge4pBD
	 MLFJkIBabosPhNaWh5cetTKfDUwfiWnNkID+Wu6mdCa8OD4Ri2WYjoUoBW1+ICn9zyQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="tKlS/m5w";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797434452;
	bh=QKtcOx/3jKVVIPEoJjCE8QmOT9OdFkZByDOKQbfRQZY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fb7br+yeQaonTAwJ9hb9QRS5eO6r7Me2re+GbkPGombpo33Q+0BGmkZp02hS208dH
	 lrWhdJs92HB5zdbgnCgmAtajCAPQNaBnDEBJK66hshfDdFrhajtxQEUSX0JN1jcEnF
	 FEEoCDnjdUiR31GEGvu2SmFjYAc87T1nnz3BKdXV8t6xGPqN7pW3fMQDPAz2BTD3se
	 3gY/2bJKtS/8MQNmIk4JBoz4kREIQcB2/5cJFGgDmsq+X3BNEQzb2dqgrteiWNVr9F
	 v4s6+kVl+spiqqZJSXg0cFE/Mgs0Os0xFwPIOedS7Pa4dvgNJDHCF9B1IPIchhvN1x
	 JNvv24DpURfMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5D9DC40FD4;
	Wed, 16 Dec 2026 15:20:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id ED1561BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D335440FD4
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jcb1zn2aQw8x for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:20:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ACF2440FBC
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=tKlS/m5w
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp4.osuosl.org (Postfix) with ESMTPS id ACF2440FBC
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:48 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so1324557f8f.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 07:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797434446; x=1798039246;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QKtcOx/3jKVVIPEoJjCE8QmOT9OdFkZByDOKQbfRQZY=;
 b=tKlS/m5w6kBLDRTfZ6BLqOSzkvK3IK1OwgQ/VsNOTpu23lM3IDJqAZ0bDtzrpp5DGW
 eqmYg8Z3Cyu5phLHkMNaaf/397NYdKXcDQMH98y0RaijDLXg9WXBS4JZx79lTFFZiVr2
 fpzZ6lYt/h7u2dsE4TuqXqY3FxCh/1M95OMCOI1WXa9hoHxrXQzdK1uAjM3Sw6+IJMP/
 URk3VRFOlqEW62PJSUQmg8RaVNDCgogaslHXKp5ZgF5JXydYOacoxpsdd/KL1hJsi3Nm
 P31cs1iP0b7TNNb6VRGm28Uj2rNvuy21zLgCyq4Uwc9UXMHQfzwvesIs6jpAgiJeXnYu
 qD3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797434446; x=1798039246;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QKtcOx/3jKVVIPEoJjCE8QmOT9OdFkZByDOKQbfRQZY=;
 b=n1dgbTg4KFyZNlveg1xWyUoTU5BjhTd7tZbxhw7XgyTVL3Zgj020+ghgot/oYI31nB
 Judv38MFMCWfqF97Mm11QCLHYaXLw8sfA9oHym+ONRBoL2HuVfNNdJ2NjEeveRXs9oKy
 PYiJPBNVQR5amBIpfTID16pz83aBeXAmQGfHoFctNRRI6I/k7rAaSsmD9ngy+zsobDIb
 RTjXusIBJ/nTkWQUST0zEp03xNh321APmywQJ9HXZCfLyHynaSyao6cQVBo23ZoWsBcQ
 ZZrxaQpxd1cZzihO0BTRFTc0GplYdV/bd/Qp76+NwhsX98tUsPiTDR+BO75ZlZdZ7IUm
 BLBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFrsbq6DXI+OamFdfROjFaguknHH1oh4f8N94j5Rv50LcRCPpQ1NP82hd0kgZsx54A5tNcaSBU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHpQEYKBXqqY8KXVEq/ue9j08NXs1mB525SQ7W/QAShpkny7AjC
 UpWdNxDkPoFJkPsBzohthxC1jMUFiEuELJw2FevH9Lp2UxLPM1GgHqz8uuzOJbCu0h6rUyvfwP6
 h5Isf
X-Gm-Gg: AZFdTZeE2bwGlFxR5qTX6nvp9eoiPapFE8FBPp6i2wukfYJz+sHOQpKVEsvgWxYhIps
 D9Etf+pgI0+gIrkmIsyQKmmXreKCsjvWB810PyLrg7X31Ka/prvv2xb604flW2oD9nbTIadhX0K
 RzlNFN6hP8TwEoHpsCD1jU+lAtbsJOblnRXJJwkPs6d4G4tBb9wDdC3DBqK79VzO1AjFFZMFGp3
 QcEnAPj2NRKegeC4T3eUo17bx2KRhyp/yrcE7E7/lA1Q6BYyyguWth/yawPqCConCymUNLICQg0
 y+iRMeLT0yNopi34wWOKu9w320gSGKx4FthSjnQ7zR8h8Vv6Yo9dbnYX1vDi50Nbq+opqEc+6EP
 0SiShtu5e18GXCo5jSV9rLaJCl8/7EsQZCg4d93J377zQwE4pDSh22DBvVDL1zM+8DrYlXcpiED
 uGZLFVPkph2+aMDTdsGZFiQ5c+RVnl/PcoNI8NxcgBkWpEgvMTQ/6yzgN0bGfOWRx+NMioGCtY9
 b4XvrUH9Cth8DZpnMhv0Mpc86KmOKYmPn7nsWyM/VQI/OM0hUUWrUlqbkxwUwEeK+F0E7xfiblH
 SKI85J07oB+zGvnzLruEwKPz35vpSzwAJ92hvfa8Ghq9VrlAlh88PZVBiuFFu/nBN9PZASM=
X-Received: by 2002:a05:600c:524e:b0:4bc:c059:a342 with SMTP id
 5b1f17b1804b1-4bd936a2682mr53197295e9.9.1797434446190; 
 Wed, 16 Dec 2026 07:20:46 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897ce769sm216739045e9.15.2026.12.16.07.20.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:20:45 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: duwe@lst.de
Cc: Tom Rini <trini@konsulko.com>, Pranav Sanwal <pranav.sanwal@amd.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <20261119183502.30B9C68BEB@verein.lst.de>
References: <20261119183502.30B9C68BEB@verein.lst.de>
Subject: Re: [PATCH] pci: fix NULL deref in pci_bus_read_config
Message-Id: <179743444567.2407626.16859334465134007565.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:20:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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

Hi,

On Thu, 19 Nov 2026 19:35:02 +0100, duwe@lst.de wrote:
> If a PCI bridge device does not have dm_pci_ops at all, do not even try
> to look at one of them.

Thanks, Applied to https://source.denx.de/u-boot/custodians/u-boot-ufs (u-boot-pci-next)

[1/1] pci: fix NULL deref in pci_bus_read_config
      https://source.denx.de/u-boot/custodians/u-boot-ufs/-/commit/6d075b1ffea89e8b1afa91652dbabacead545f2d

-- 
Neil

