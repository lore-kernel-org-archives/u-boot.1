Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164B0606A336
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 13:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e4hW8IJi;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YpRwicnt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E40ED40A7E;
	Thu,  3 Dec 2026 13:47:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VaB-YycJddGn; Thu,  3 Dec 2026 13:47:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 494F940A8D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796305629;
	b=T6D6c862URXQhYcee/hN6lOFjXR6W1ILWcWYNskGtbBuN+nmJq0kn30s9OW/2W9FJFQx
	 E4qVA2tTzvY+5outG6PYCOFF+2fr31KU6peljqx27h/4g7onRHUoVXVjNOiZ6y93g3HFP
	 DCoQfYQBvFpbFCwDQ1yatVLbfXlzam0jMnOjWSNoAzkPYByQsiKWyzbOmjqsws87+c82b
	 xE81o82xq5n3g6oZqx52utsE8YVCpLhCAklr7WJTB4QcAYWVJujiDA53gVUC+XZMbEGbV
	 mRHTqLjaLXrMw90rBMqX2xTn6bBmpTZlofKk8L6b8lMdIqQNK33Qf4T9UUrHcwkWd0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796305629;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=yEPO7NkCg/ygVBw2aqGYCToapdQcz9XJG2vbnI0yBxw=;
	b=qtEojuf7cKXxp0E/iQyclrJt9wkU1knD6aenD0pYXOVOlJkLUZ2pdw4bFbrOTbePZM9n
	 A9cbAbX/rgB5EPN+Oevn3EP+IFO92GQgXGT3axh0DWklqPRhU8xYaQoS+9RXQyrYPCSVw
	 ik1g5x/flAgMbdvTjZULH9hR30KrgkU2KzLwAVkJ1ubMmxu7xgHp7Bw4v/VKL3/SiwgCL
	 yqquDZNm5dsIY2VT6bPDXNywUkGRPx5v8tB0lwurqu3ZFixWVb2TqtkvINPc2ikOK7gJ4
	 1a0WIQOVI4iOogaIgxtT4LGeEwiMd+Uo6v7ZCnEcmDX4skbnYuAGP0zK1sKxvVk28pg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796305629;
	bh=yEPO7NkCg/ygVBw2aqGYCToapdQcz9XJG2vbnI0yBxw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e4hW8IJiTtImPLhqCRUhpBH3b3nJ6k9IAByBzrPh8x28b70UWjh7mSs8U28lclblJ
	 2VpjtqTmrDrNNNXqsaNI51X0xCEa7lmWwLF629ym1+mId7Jgh9jzKALWRm57YfpVnO
	 F76UqCWpQ0GzRCjVHGtjOtOZkymkDxt98kk4B7E7sMiOIdtMpMIlkllQmvwAO1MbiP
	 04F0ZKQpTmz4yY+qXnv3X/VWOpgXhcS0L55bjsTjUxRSxdKjd0jb9xwh5HGv7miAtb
	 XqXYzOX9fr+V80/Om4uZEHnS0wVJva5BHMnq+L78Yk9VLpdoDoGyAFaPcg9zE7ClBM
	 0Kb34cyyAaQZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 494F940A8D;
	Thu,  3 Dec 2026 13:47:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 50E073DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 13:47:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 42C9C86504
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 13:47:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S0an6XCZEuzj for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 13:47:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6FC3C864FE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=YpRwicnt
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6FC3C864FE
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 13:47:06 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so10917466f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 05:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796305624; x=1796910424;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yEPO7NkCg/ygVBw2aqGYCToapdQcz9XJG2vbnI0yBxw=;
 b=YpRwicnt/JCBjTGKNrCLin4EvEyLoFx2XOpW2fAIXxAujtbEejIlVJEG3Tx5EyPzsj
 FjPeUYEtXF5PyyvNMExYuo6Mu5DazLh8hwgwu0Z6nZgsfOsxkTMOFPevhNPDNmF/vIkx
 xmdG0n7niNq7TMvNe2Zc/kbUSuovWXQJERH9MXIRFYYjyB3Qg4CxXGB1ruqenyt5y/Vn
 AWBNPXDTHIwLvu5kmjD4pchfjzdD+TqjT8PSGXEaNQ9nq6NbrvxWi2qNMNlTMuCtj+z9
 4kcicTQRWhpNy1TLDq0TS14n6YeuH56mL0sDl7mZx8S2szj5surdpnOOvICMKUqUfWz4
 zyUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796305624; x=1796910424;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yEPO7NkCg/ygVBw2aqGYCToapdQcz9XJG2vbnI0yBxw=;
 b=S3uBEveo2hBM2QEeL4XeNDMrJqvJWIne37tOTcOhX/ZCmZ5N4f5Cxl81fQ3e0Mnuzj
 5h55NOoA1hJCKu5GJ3m9d8HuZAGBZolAnTpLVkdcV10W0nDTb+x54sut0PK+fkWisQ0+
 Lk+/SMjfDGCrYOHsMWReNrZFiM5kRIsAeFFggORfCpgWS30CPy69QmjXR3DmcAN2isFW
 ruLNd1/6O8Nre33PzQcDkGW+TDJvvjhu3SGVSyNLhLXviS3Ut+cQoJCdFi3QshCxGjBD
 5b6itn7RGxP2AqSLA+tJEMWjaqiRuZNfX46W/S8nxCPinvbI0kPJ/XidPLrKZkpP8R7R
 yNmw==
X-Forwarded-Encrypted: i=1;
 AL+hErFfscN3My38IpN/RxqDWLLv/29kBjcXoZEHeg5qqGphDEeYaiDoKr2sNloGZtiXfnfy/i/ja5M=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8c5YNzn7RmOI2XQ7iwcsNSvqTflG9w1WkHXkY2gXisQTMZSoeR
 fAccxRGANkmO0YMTZwsS93qc3jUUM4+TK2oIkWfOAjzWbLvCRqV3qBpN0gr2dtYLaAM=
X-Gm-Gg: AZFdTZe7Q4OKXppVN/CaPDnoWeIC1iRqZylR7qsCwk0UgjRcz2XTnByDu0omXQxfPjV
 YaXp93eKsQvoqa8CJuXw3ME/sojf6Qxpt8JsPShGlAyjTgqJye2tP/EccrtDp9tEVVb5KZybMhv
 3Dp3VA9COM0y+LSpmdfqdT9/sJDXa64rdkdVG3MDIQm6422QjkTLoN6wF5e7CEQ35d7mXUuxoig
 nAE7TAysHi4C2+X6U9oy+rrVczlMIwVhZb+ccGC6xc1cXBVHkUHzUJRhZKRfya2f8S8yL/pzucM
 4ukzBm6321jJA+Pl/FxMVhQaRgGCDUZZnonPrWnUIhO6FzuCku9SoywHNz4UvJH/ByM/yZyItLy
 DbWfY8Z7HTUSZzearmPjHV4R//JZHA8u2pnuW5VYJAUv+zXkhDUa5gzrr/cBasHC6l623CD8PAO
 pnaou9GMKn74kUIGLho5yvPzxbbkj9t8t/ql19JhwHIjSKgfR6cJyTCJpznvSAU+8QTXMqy63Xb
 1QkYKbFdOEdL93BO8vZgycqhtcYjghAP1fMCrKnI5RRdVEI4edNqeGpUqPpvVw8g2dsuLWeo2GF
 DffbCcOhUg4zTXduqg5xDbsp5ek/kMv8zvpimZtgPsMo+Bi8Yhc=
X-Received: by 2002:a05:6000:27d4:b0:4a7:ed95:7c95 with SMTP id
 ffacd0b85a97d-4abb560e21fmr60105224f8f.51.1796305624465; 
 Thu, 03 Dec 2026 05:47:04 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab9cf005f2sm70879234f8f.45.2026.12.03.05.47.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 05:47:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] fastboot: improve the oem format command
From: Guillaume La Roque <glaroque@baylibre.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Guillaume La Roque <glaroque@baylibre.com>, 
 u-boot@lists.u-boot-project.org, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Patrick Delaunay <patrick.delaunay@foss.st.com>
In-Reply-To: <20261201-upstream_fastboot_update-v1-1-8d5d17f7100d@foss.st.com>
References: <20261201-upstream_fastboot_update-v1-1-8d5d17f7100d@foss.st.com>
Date: Thu, 03 Dec 2026 14:47:01 +0100
Message-Id: <179630562188.1227555.2747453212244905363.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305623; l=596;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=ry0Dvt2ILvbQQD7jBJrVCH4RWjvmljPcSINeANFBVOY=;
 b=anHQEY/fwgeOwl9qG99IV9jsZdAfLyNf4KHcwkteYYgHhuucnvbbMqzhF7qeIJe+aaPOOEuDn
 JziCqFmNgRQAzFSYmf8UF8ndv7+Jpig1IzwZP7I9fQA0f3I2QpmeGJq
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 17:44:31 +0100, Patrice Chotard <patrice.chotard@foss.st.com> wrote:
> Display the executed command 'gpt write' with the parameter (content of
> variables 'partitions') on the U-Boot console to provide
> information to user as it is done on other fastboot command
> (oem_partconf and oem_bootbus) and on command errors, provide an error
> message to fastboot tools.
> 
> With the patch for example the trace for successful oem format command is
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
