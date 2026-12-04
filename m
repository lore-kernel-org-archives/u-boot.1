Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD5B606A33E
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 14:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QjLF4dbr;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GraWbHOi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DF58361C6B;
	Fri,  4 Dec 2026 14:31:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OgogfSjsv3-j; Fri,  4 Dec 2026 14:31:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3162B61C56
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796394691;
	b=BjUZnyotXLbWbR0oHeFdmHvzhh3wuVjWIl8Q5MQ96K0mB8PovVgyr22irU2jbnRGLxiJ
	 Rdtzv4Zw4zD9hG2uRCCzgFfLVWVJzuSuKQWBvc/oMSVskIefTGOamwf+p2utebx/XVw2d
	 2v5ByRjca+VeejWV93/HwG9VsuDT4eU2hP5S+u6PlN8CWDWcUPW641iQS81srN7tgYd4B
	 G28/fjUiD2gqmz202yeiCuXLXrBq1iQtFTFPSDlFK5xKavuuSq48vyrBCbJBy7IeOWiNV
	 Y5uesFHtkV711+7bKqO55+6SYtbNcEHPw8QpIbFCYaaJD2C/2j3XWbEtUF0IDt9PD2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796394691;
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
	bh=vQgqsIBT7Y9HunyOwKXeRg7X2cdgrO+fJS5a+4dy0b4=;
	b=NTR1DkbcCQ4pbW6utlGWjaLWQ5V/dS9C17nS+OVQmeLGMyWOKXyp2rxTIdZg0k2aRfwQ
	 DU61GG7Z+PbqJxPxuekvzLFgpzJcDXWM3W1mTagjt3tYACdBG75oTqgGEYHOWBVOl0dGW
	 FUwe48ptBNzuwQJTz8SaOWfSbn1ihHupF4D+H1wOUm2P3xqw1/4GimdCnaVG6iEnMSoPO
	 KU5jCVXbpaydXPKSZeBkSt/cXxLzzC93rQieaXtl/AlGfkzUW/WkMcX1psybYKJEY42Zt
	 eLNQojb4Ja4kQFnbtVeKtXpSKWK3y70UzKCcKga9KEE5LX79cZsIvmhsQWn4/3yWByA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796394691;
	bh=vQgqsIBT7Y9HunyOwKXeRg7X2cdgrO+fJS5a+4dy0b4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QjLF4dbrvbzhqsVc208wQnquCt78RiOai1av6lBFOi99SVyB3uEgwGudoR9iTWu8g
	 nsAVrGnn86Lj7Xy6TvVfEx5lknhdVsBvQoEq1Kzdhu/q1nGiWIvlQxurbytSYiXR7h
	 ClHjx+A6y6X7Gq5Bh4YSMLC7Bwn1pRITzAsF6cC35a6TnL/MhbbvT2vErJ2lhioIko
	 AywOhCTrcBAcWtdi8EQOO+KQCzDgBI8QNHTPiwZdrwpspecWyWwh77ak7V6bv0ftys
	 AqXuIDZmHIZRoILViv0ijuzl92TL+W0aE0XqOUf6/qwrVEX6NNCPJVYjzJJWgkKQ2i
	 t8aUcsvRcK56A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3162B61C56;
	Fri,  4 Dec 2026 14:31:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EA7F2120
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E829785F40
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pfVXwcCuwopY for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 14:31:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 22CC2846AC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=GraWbHOi
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 22CC2846AC
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:26 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so849910f8f.3
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 06:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796394684; x=1796999484;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=vQgqsIBT7Y9HunyOwKXeRg7X2cdgrO+fJS5a+4dy0b4=;
 b=GraWbHOimX5fEsUDL0rrTdxHfKpfgcNl2fKDEpwt7AuJGT57RXevvW7AV7SrY4otwA
 rwsRj3QDxMWpPAyL/99TsRjcf4phRKeto+vH7R5zofSp1yKUymReh0BkdhCgf5Rew/mn
 WsJHWv2dYB++uICzYP3hi8+1J75zVVQAynDMUDBcI/KmplS41n2J+ifEYYi7XTopSi5O
 UczGr2njlHg6c8bGW1BYKCYMW66NIM/iNuxfuUriSdJIvMGZKriJA7fhEppxomSposIE
 K+OGRIQLkOIpBine0b/VEUubKYphaUikHjBt60jpRrjq3ak0ekJ4iG4kb4MYijmUICLm
 f58A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394684; x=1796999484;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vQgqsIBT7Y9HunyOwKXeRg7X2cdgrO+fJS5a+4dy0b4=;
 b=CDxXBsozEalUwkaU/oz01G898ZGoKWJzOoK5lnZ6NH9LvpR7S/9TISAV2Dooa+J0IX
 70Y/XedAEP5lC/7qLJhZqhBZTq7LEgNNH1xMSqfwQb9fjG+mjpZ4HJSTBQ18BW0WVK7E
 d+dFQDLz+uRIjz2ieFa6UfpU4GCIriUZV1sjCT/CMlmOgOLgj+9R0Lj5CMRZSSPXAEGj
 oGXIkNuFPl0ALr/oKWJuUBEC4KHiWcJvbJUdN0nNTzAtDQ0ef6LZK6TZyBtec8vNx/ct
 qsr98TfLki4TQz7w+OVUWxAzxXlia+l3KakflzLr77WG83pilyEe38ZynqwIVojT1z0S
 V6FQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEUVKB/Yz08BeRi2WERqZbGhMfhkU/vLRZ9tvYqJ67vFEExSAd/zfYS5DvWCvMxnwYTX2zMO8w=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFeGJcEa6uK86AA8oR9EjMuoswtzYD1P/z0wz4Tvcf5lvXCt0MS
 XV+ncqkHB1P9/h1iB+4lIuXP/JFzsaA788CMMbKZPxnQ/RbOtrAkFFjnRbKz/DybzII=
X-Gm-Gg: AZFdTZegsvvotwd5/frY5lCMiX6fJXHUQ2Cba/gai9ZtDtYdrU+/+/ka0iUBa4W3vWX
 40bLlKx7BbUi5FFXO0hF2kp85a1UrV1Se9DXKV60fZ//kmWiXBcVfFx1lHXvW43USAASNrTI9Of
 u6JSdabGHsDkthibJ1zZVvaI1D1F7a3VnIsKtpWNCbT/O/edi4Fug0oWGKWI4AeZxcZIn6UriqD
 ZEhEywXXH63qVzfgRHs/duRslXvTy+oBoz+sMv/SV/hoppbO6yHGGOvM/ANEZP/TdRJVu2dRuYv
 jiPr4EtPj8DppJ3NR4+jT3WOB8TGmNE51YpwXQd/Ms4Edu2nfdWUyTXmheauET0ft8Vfkl7VWVp
 zSYY2vh1M1B1wxHTyrjM2YA0J3Judh1KDwKgXzcOUiT9wXkGzmmMYc17o0m83pJFRZ/f6ucwnWT
 CM1xxvEXWBdtFXA+g6OTAGtmGhjH2CjNegSBkxfBiYNBX3wP+negxEoZth03pQ1VY2DqFFF4Iob
 lMjHd7LXM92e8S326N+wEwgGWHMYipuz3E9lFukn8W4eguAq1oCsclTbN6kIv/eXfWqiMohkXaX
 P++aIg/ByA4EkCp4Wo5G/i8JaGna6C6sqIJurZWuU0+WGPM73MynUl7KfCZz3HnmsV7cBFU1
X-Received: by 2002:a05:6000:4210:b0:4a6:a5f0:be41 with SMTP id
 ffacd0b85a97d-4d1ec91bc63mr4794710f8f.54.1796394684369; 
 Fri, 04 Dec 2026 06:31:24 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad3a5sm7037333f8f.9.2026.12.04.06.31.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:31:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 01/11] net: fastboot: separate the UDP protocol from
 the network stack
From: Guillaume La Roque <glaroque@baylibre.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, Guillaume La Roque <glaroque@baylibre.com>, 
 Tom Rini <trini@konsulko.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Kuan-Wei Chiu <visitorckw@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, 
 Julien Masson <jmasson@baylibre.com>
In-Reply-To: <20261201-submit-lwip-fastboot-v1-v3-1-bcde28f6d2f2@gmail.com>
References: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
 <20261201-submit-lwip-fastboot-v1-v3-1-bcde28f6d2f2@gmail.com>
Date: Fri, 04 Dec 2026 15:31:18 +0100
Message-Id: <179639467885.4144025.14252377627396288200.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796394680; l=461;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=LPZrHYyLoDyB4ZB8vwYJ6uULCFSzekwuPGmaX6ZyPq4=;
 b=R/kfz1NhvKP2Zcr7iGYrPZ6YiVIfPzyhdE89pE+rcKSHVWOpSm5PgHMQC5jdOxWThsToaZ6Bg
 +TCnKcMB4InAUNSJ/5UaaHl6Zm+fHlNyDZA9r+O6zZQjj0g92dK3IKq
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 14:32:42 -0700, James Hilliard <james.hilliard1@gmail.com> wrote:
> Move the Fastboot UDP packet handling into a common file and leave the
> legacy network calls in a transport wrapper. This keeps the current
> protocol behavior while allowing another network stack to provide the
> packet buffer and transmission operations.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
