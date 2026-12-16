Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99786606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rKgosiea;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wCunLN6p
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 73F5941003;
	Wed, 16 Dec 2026 15:20:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e70UVkpRBA3P; Wed, 16 Dec 2026 15:20:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E865040FFF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797434454;
	b=f1RJOISeSIeiM7Veci4ZeYTMtCmQ4baHFPyQypqJvG6qN86ox5HujlL1qmMQ5DIj26YQ
	 4A45p30tMXHaxSiTnej0MnUYqpWpFIzBW+17goZpnTEBTfo7so4EwqCqjIeyYxoaonYtZ
	 6bgbuNUoBEYYOP4MOAb4QLxovqXC7jAlxN0VS+dT9zqVTw8IkXM8HDrwvVVygdwz6IfD+
	 eSqxY3DxKEQzgbagIk9NwV7S8kWjCHQd9raaRmoZn6R8fU24sb10wBhkajHC3rq5iAuLC
	 Qk8wLcuhAlK78x2uWQvItyFkAbwcQTE5ZivfwIjn/AYL+GrlikZRVPmNEXRwC4c+F8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797434454;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=t6xJMeEf5HT8LIDrpP7ULabCs3RjX9oi/SicQ4OwQ2o=;
	b=knNjyxuceGRI+XMOtyiP0mIlSvT50u+HxW1nmpCKjq5F+vEF/1MlZpxe5CMoCG8E3gCB
	 JVdWzx6lwu+zGzqe+LqJzWZh7lmvwsticpaXFdmwk8VVV1asOmkcaLyXD1Xo/ByNhNYwi
	 p3E4yciVzL3Bzg3Jxxd+mi9NMkLI1s58jAMZ7eA1nb0Y/J8dioJew7wUqSopkVvWqymP0
	 l40+yisW3/EUNv8Gdu4wfKumYOC5eey03riEe4DkSjkfKlkTZL+5uSuYTKBWH47NzL4XM
	 irM/lvpYn12FK4bnof23V4LViRNXTt4nUlP1zJgWLvDXsZPg/9Uuxc5tLN4G4u5ZGtA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797434454;
	bh=t6xJMeEf5HT8LIDrpP7ULabCs3RjX9oi/SicQ4OwQ2o=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rKgosieaDSB6Sij70OLuQIpBRkMZs5tSiS4VLAD2IAE4BkXUmPYXBGSOvi0nRyxa/
	 LFlsvxHUl33AX+f5U5lEOIoCkh2qJFNGENGi45RAM/xBwTrlwZM4blhOajfNh6VLb6
	 VTlxSLe2Xq/UEtVr3m2dBkUM7VTqOTmVH1k272IrpMyDmqQBMKHKMoP2T7FHnAjHai
	 AEnPiiRHXr54PqoP7LUnhBdj47ygFx6ooJUWM8UYcFWazPO6ppeEStE/K6iWovaRr7
	 CCMbYD+V8c182mNpZM+5c8t5EvLw6gGw5YHgJxWV/BOyHxr8U2ZUw1YTrKqc/uh8fa
	 UWw04NVsP4W2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E865040FFF;
	Wed, 16 Dec 2026 15:20:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 392682FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2AC9382132
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kekttILpR7Qk for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:20:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F29B181FA2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=wCunLN6p
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F29B181FA2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:47 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so3534175e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 07:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797434446; x=1798039246;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t6xJMeEf5HT8LIDrpP7ULabCs3RjX9oi/SicQ4OwQ2o=;
 b=wCunLN6pwJeUuCrfG/XImPHevZ7kfEY6OOR7hff7imC/zcF+BDoihC2MMmbUcYyTe6
 eKdi0mSpNLmSvN02sIlb39+7lwOsY2aeBVxOjz3TAvm2cC2gkc8ZcoJDmAcSdEoeBBJW
 16Czx5bsE271qFfIiMHUpiAQWFQHdTXg/rLGb8ykCzpWjCOP4qfvwGdPirSiFmoyUgSK
 dCsMvH8H0oMB+mJMFDA1eNCxFQgd+uNrSKJfW8Uk73z7fEbM6Ss5vBr+knNh182/7auZ
 zi8ueQwtphe8TTWZrzlUVXLBxVQJOz7X2wxZ3Xay1ZPN7MF6eC40cVKrIzsXhTkhnpRQ
 y/iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797434446; x=1798039246;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=t6xJMeEf5HT8LIDrpP7ULabCs3RjX9oi/SicQ4OwQ2o=;
 b=XMe928gie56ipqPMzivsi52yiHW7n4jDutEejTOHVeIPvXbfosbEx9Ez5QT/19lcKr
 jKxQLZyjdZcm3oeawqadz8Equlmfs4us/0w9CfiS74GQAXr9nf9t9FdDQMy3Fantx5zX
 LuE7QDuXJODQPOgK0gKPTY95+Rs5rbzms9rc1+WZxA/pif2ftLQ5rUOmcUc95exQpOI3
 eWs3DTt+CjmjcZV2acDb7c8TzOYxWk/p6ij4qCd48dAecTd59r0F/KL1QU25ptuKlBYA
 iK2wMNISWPQjFV4ya97ahi7rfL8CJXRRAlX0lYdBSOr+v0fzBeVibx0qCdfODf2Z4+CS
 DgyA==
X-Gm-Message-State: AB4q+uERUD5Dh4SJQpKOjWoAezx2PA2bvJnwvEfiZCf86nqMX9AGA1jS
 MbAiMiXgp4E6IAJFJjwAsTltqJXBXnSD7vg1Giknorcc+R1FuOEAEVYukiArReJIa0aYhisnmcd
 mdO/A
X-Gm-Gg: AZFdTZeemm0wXdCaRwVTomtZyT4jCU8SGMSklU1ipwW6KEGEDlgejr+0AFIGmyqUGDD
 1ATYm9Cy7kb0eZZSfP/mgnSIUOqTGh2Ce4g66yeSx+TUpsPo64RK0+toYytc8UOonqUZlIkL4dV
 rzpOkmWtWqdHnoG4XJJnEIP7y+3tu2hC3UXOwlCm9pkQmMfSIaRsW79A9h8wmkcbK8NZj1e7xSQ
 jV08Gxm08zKivJUWGQ1zQomqzDMtx2UGmRasEIcLWAMFLniuUnP2d56rSrCp5Qq7/6EtdlCYEa7
 dNMrorlaOKSSeZvFnZY9U6OG9hgkHy0k9+jzMSl6HE7yDlIExN7XBLselpa3/tBBG4hI258LTfe
 kkdVbWUaKVpQMCf86/q6jxpyPwf1uLsZG4xE1NB+uIBlGMLFd7RkUPFmRH/fyzvPHB/Ml2j54OM
 tVvaJO4ZadxypaCS/9HONUm5ThhhikOE49QMXAeWbdGWttcRnrI+82twHTIz5QaETBoAY/hcd5b
 V9s//SxjV09JUY6NNBAyLZqb5X1QgAbI2+SUsPkiDYAtoXLNzmDYfbN2214Y47f0Kdhf8bn0OqV
 VkUNvYByBS30vUgGBViAfyBcV/xtgGCuLenWQGd1eLz/vCoNMIHqfzbuooyTGKQUGS5CsNQ=
X-Received: by 2002:a05:600c:c0c6:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bd92d06f8fmr49335085e9.6.1797434445542; 
 Wed, 16 Dec 2026 07:20:45 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897ce769sm216739045e9.15.2026.12.16.07.20.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:20:45 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: JJLIU0@nuvoton.com, trini@konsulko.com, Jim Liu <jim.t90615@gmail.com>
Cc: u-boot@lists.u-boot-project.org, u-boot@lists.u-boot-project.org
In-Reply-To: <20261209051837.3428755-1-JJLIU0@nuvoton.com>
References: <20261209051837.3428755-1-JJLIU0@nuvoton.com>
Subject: Re: [PATCH] pci: npcm: Add PCIe root complex driver for Nuvoton
 NPCM8xx
Message-Id: <179743444500.2407626.2966256305265978494.b4-ty@b4>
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

On Wed, 09 Dec 2026 13:18:37 +0800, Jim Liu wrote:
> Add a driver for the PCIe root complex of the Nuvoton NPCM8xx BMC SoC.
> The controller is a single-lane Gen2 root port. Configuration space is
> reached indirectly: the target bus/devfn is written to RCCFGNUM and the
> access goes through a 4 KB config window.
> 
> The driver:
> - releases the RC core from reset through the GCR INTCR3 register
> - programs the AXI-to-PCIe windows from "ranges" and the PCIe-to-AXI
>   windows from "dma-ranges"
> - drives the optional PERST# GPIO ("pci-ep-rst") before link training
> - retrains the link to "max-link-speed" after link up, since the RC
>   always trains at 2.5 GT/s first
> 
> [...]

Thanks, Applied to https://source.denx.de/u-boot/custodians/u-boot-ufs (u-boot-pci-next)

[1/1] pci: npcm: Add PCIe root complex driver for Nuvoton NPCM8xx
      https://source.denx.de/u-boot/custodians/u-boot-ufs/-/commit/9d705aa3d9853849b0744097f112af51887f052f

-- 
Neil

