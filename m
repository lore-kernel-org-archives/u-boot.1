Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D34606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 22:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JrCIF835;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=WWcqJilZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6523C40C64;
	Sat, 12 Dec 2026 22:35:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l8JSVdZP35pv; Sat, 12 Dec 2026 22:35:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4AC4F40C17
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797114955;
	b=FbyKL+I1EqbQe3SFalkD6gYeVbb58PoBr+unhWIrxyLAtC3A6nEstwH4gzyJU7YaEn1H
	 nNefa3QIOujOjMGwxBJlz1FzimZxDCz75Or6ePjGBWuJwNtEncee0SEfHg2S6W7zzymEn
	 DBC/zO7hOQCu5EbS0LlrFpN6qtWzSh40/04EPfkKxkgk22Z8b8GsrzSws1nYfAgaqhfCA
	 dIazUqLJpLChpqdVaGzpmvRS1Ny15U4SOp5oTrl7nZYWLjr1DMjGy/fIJx4AMLZeTPksN
	 WDS3vewYFy2hacUBLiMQzIc8xmIKRsUbWMbizueh6mzLM+HP8EUtVKh8slTUKVkKiGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797114955;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=VTfAaE8ocGoz28fx9mxAFCI91wATD5D6w3wK0sUAWK4=;
	b=cadsKhos5C4BClL6abX6DZB7RbNexC4Bzezkg65H/rfoSG955TyA/y9TTcTXKn+a4bg+
	 ruAxp+cFyFdHaxhQzVehf4f3pFQYnRg9jzyPRYrCe7qk/Yr/Q9R9EQhn6+77J46viimIs
	 Fv5NqAYgxic9iwRkHrrc2Pv1Zp2DxA6YL1PYhHagNp0WPuEFXI15PQzb2kRN5t+egVUqt
	 Vs1y07WC5A/z9JTLuG67XT995CaKzfbyXgmeQZ7OBv3zTcnsNYlmkseN/iARA2HBvaO3i
	 ghpy3omwzJLh2MgNOKkasoagSKEubIkBwdcDV1FW0VkNqWIar+8CkfYSRqDuqyoKB+w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797114955;
	bh=VTfAaE8ocGoz28fx9mxAFCI91wATD5D6w3wK0sUAWK4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JrCIF835ZQm1VGd45wUND4+ViZ3DbZBR7s+AJEUIsMIWqc/zUA+APZ6PmC+Fq5XQR
	 AiYZjhfTXev9krOB9rgfdCFsxvyJA3DU+qmhgR+WByKayyAA4gqN5zXCVw/7XQFjcY
	 LbpUUOAaY9i1eLmlVZc4V/IdHZDrmVj6IbFs711nWxlFbuawFtPzHXPxzj17cPn0+N
	 jhMVE5kuNraE2YXy96fjhdXOxRSkH4/rsuKPw5rCXpA5CbQtjJvWe4x82OQxHEBD89
	 GwqzsCy+8vy5NWgBINdLbkqWv9/4pbOax+97JK3omK34RW/R+nMIxF1/g8cdm0Tf7m
	 WonKUQmAKtRhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4AC4F40C17;
	Sat, 12 Dec 2026 22:35:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 25F10778
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 22:35:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1666F4008D
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 22:35:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1lG_KHsxkXSm for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 22:35:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6E9044004D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c32; helo=mail-oo1-xc32.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=WWcqJilZ
Received: from mail-oo1-xc32.google.com (mail-oo1-xc32.google.com
 [IPv6:2607:f8b0:4864:20::c32])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6E9044004D
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 22:35:52 +0000 (UTC)
Received: by mail-oo1-xc32.google.com with SMTP id
 006d021491bc7-6b1afdf5196so878687eaf.2
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 14:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797114952; x=1797719752;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VTfAaE8ocGoz28fx9mxAFCI91wATD5D6w3wK0sUAWK4=;
 b=WWcqJilZ+b3aDZ5mE4WF+JSHnOe3r0WUduGFreRczDyaY0+vAG6t5yYdxR3K/rkHZj
 loSwWtz9EdgUyR08bfBx8FzATvZ3wY9UKMkUrL2pLQX6gwrLDSbQ68KY8n2x0rnd+e2G
 j/BDo7PFcjUoTpIwKJHMrGkPbzCTRQNebQnPk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797114952; x=1797719752;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VTfAaE8ocGoz28fx9mxAFCI91wATD5D6w3wK0sUAWK4=;
 b=r6NJEDb7ASQKaT8LfITIVD909/DOlyCfj3me4b/JVvKyV9WmPVGBqPPq2NF1kVvYiq
 2X3nOH9y1+L3TLuI94wADhwP8HAD/NT9o2J2pTxZiweg/slilbgVV99QEuYQRt2aEdiJ
 tgZsLkU2cL6UToqrxNd9lcbn8Bvn8sE6e32jPUHCcczJeJ/i/3P+9ezJaMVotyObYUuI
 PN1qznLleloVYHIa2hugnqA/YaI79gTt0SfcpYW27v+R8nRr5Kzhq169B/SOZmHwIFFJ
 1OpD9omUnQ2bFQSI3DxW61Y+fkV3cYVmXao/Y0BKhnk6yc8QUD8aFCfyh2iJaRPz0KLu
 SRNQ==
X-Gm-Message-State: APuU4Z+zJYeygfdHa03bpQJ/4/1ncv/N5nbFrjo9T0GgOhxvL/wJeM4z
 +wJEoe8s0+6vi4fNSyBZa9zKje5wDMj7IBuYYucth1xXaXU2yweNTsA8ll9PUsdzjovS1jOn+cV
 c+2ItF8RGL5Qv
X-Gm-Gg: AZFdTZfHmbbNWZe8h+mLDh0reRYwxkLPypj14/NQ6cFzNf9a+L0J5CEd2FptTGlotw2
 N7U+YDA3LSevV0hAsKYyb/ndY+OVZYEO201WmMm7bmxqgmGKMQFIt2LDyP1iIwt/94lGiWtZmqs
 9LfSAuiKgdRG7IIxYm2IFBYdUvLDlgRUmfDzMyV2r8CUxPjH9vMUZTXxpqOMr6PrSkywspAI3/A
 +XjkQGk+pylXFn6saxT3pZMV/ulpNje0/kLV/dD/kc5wsL09u4XxNillbTpvBhv53MdICnS3fOd
 wV3YSt69f3xTtnt8KcoSm5RKW0lnnEd3h+xFre7yQklj3eYTKwUo99V+VHpRKwR/MnroyU+TwKa
 R1lxxOrDKFuDamt0xI6GQ2Ts/rsweGqCYqBxaIBwKie3IlSXTxdI07PHcLpPYgSGYdS1K2OoQQO
 leuwjBwVTnd9Mj2rduzM+4dTQ3Wu+svJvIDJ9mdQ5KAKpxT/q+Qn6mm9wftLW+gw+R4BcpydOhO
 NOPUBVuzdCJ0cJqFnKsj2Qlp0ikBEKkzt9/qbn7h3fh2kv70B8da7lk+TWhVvrdf0+K0GOq+7Z0
 dgfFIeEHbegSif96/rRxaiy4V80k76CMuNMrbZ3H/Zb89zXFjlMBz52cDKJHztuzUxFU2Ng3jEK
 NK/QWf8O6enMNvZDD9FfU0d19TXiV5L1x3OdPFF1c/G+UmdhIaSsF6GyEDo5+W/bw1eRn7oyULE
 WcWA7bdnIPiHhDk24WeXNveIl97h19hzBotxAI6IvibXTa1OnEf9g=
X-Received: by 2002:a05:6820:211:b0:71b:85a5:c1cf with SMTP id
 006d021491bc7-71c5fbc2d68mr2697383eaf.26.1797114952063; 
 Sat, 12 Dec 2026 14:35:52 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c5dc3fa77sm3016742eaf.10.2026.12.12.14.35.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 14:35:51 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Nobuhiro Iwamatsu <iwamatsu@nigauri.org>
In-Reply-To: <20261212192058.335261-1-marek.vasut+renesas@mailbox.org>
References: <20261212192058.335261-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH] arm64: renesas: Disable SPI NOR on Renesas R-Car Gen3
 Salvator-X(S) and ULCB
Message-Id: <179711495111.3701784.7391741909487784997.b4-ty@konsulko.com>
Date: Sat, 12 Dec 2026 16:35:51 -0600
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

On Sat, 12 Dec 2026 20:20:47 +0100, Marek Vasut wrote:

> The SPI NOR support is not used on either device, since neither device
> enables SPI NOR connected to RPC in their board DTs. In case a customized
> device does use SPI NOR, the support can be re-enabled by reverting this
> commit.
> 
> 

Applied to u-boot/next, thanks!

[1/1] arm64: renesas: Disable SPI NOR on Renesas R-Car Gen3 Salvator-X(S) and ULCB
      commit: 45bbf7f9cc19657ef5d69006c7364fa25d568079
-- 
Tom


