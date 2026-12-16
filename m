Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C86F606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y+cyAaQA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1sSoo2J
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 23B7D82276;
	Wed, 16 Dec 2026 12:54:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bYGACwH_Q_W1; Wed, 16 Dec 2026 12:54:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7615882277
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797425691;
	b=RRM+4SsRTU/f8kf7FdpOb67zUExggvCbLJMlJYmMxTs2VTGHkUXuepHInwWUJkSnObRC
	 bqf8NhTBxGbOfPi5aD7KN69muLGZdzb/wv8Q2oPHJSiTPvv6e6Twm/Db+Av7qtcAaehBR
	 dHU+TRE0ASWO83ZJcs2yTcUvJdd1pb7nXLSUgZ2Z1tIlsxiE4EDRRMhR6EBFs7OowZ4BN
	 ZkcQ95HB8QwVPHcs5x5VizmD9POLUXa1UCsEKW4l1VkAnyBhsSLGZGUXa3F7vp0pds2a+
	 U/Z6uE4WoSvQsragIjoKqM3NKSvv6cdfgkIgUdKOBgPZ5aO8z0Aw+8Eg68+FAwpdd8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425691;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qOSCLCbX/y/f+cNy5mUCh9IDcZKc6VqzMGtnJUBYmLY=;
	b=bL73y4Iw8QZZ2Y/Uu9cNjqG0t0I5oPZaL5U8mVBOxnCkQutKMzCL9OLz5P26FnFNEMii
	 +t3ruYl4U7wTm9F7KWa/KA7fo8CRRozuo94OMg2Hwlo6mZEqtqi5h2N3Ta/pAatbNLL2E
	 HZQilt7IC1GOaOEPEVraXJw1Buv3U+IDGT9H7I+nKkK28X6zS6sfUXWgtlBnOljSjZUzu
	 3g5qQKZVNcvtlKZCQ9yYgOpQPf4NeUFQkNVwcHgD5lqP1WcOk6+EzpU1DH0l/Mo5DvMdk
	 WHEHPMDIj6LEHCYJycZm0wCtTWk4yn7tAqeE1ZGuoejulMsz2aL8aBjuVEfVRLiVXsw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797425691;
	bh=qOSCLCbX/y/f+cNy5mUCh9IDcZKc6VqzMGtnJUBYmLY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y+cyAaQAvQsecwAQ+ybqlk9nndVhEnhvhzgA29PlggYuDYkq4MsXcTVuIisp4PoVp
	 4grJRAk8ZmKmLpNhKAmdDc+o0ZxoDTlqknD01TbuFBJ5O8odBY1lgge+u71+DlQ4zr
	 X+LaUSFODuG1pZihgi4xbUMzw3E3F8vRIs8F8W8eP9jTaeGW6eduL8U2q9foovV9bQ
	 2Zjw1oDuY2ogTrr8LgUDgn4TA6oZao0DS2WOa25E6IPe/dkE9Sq280vGB71y122E92
	 bsRYuwI1kvsd5X0QQxp2z/lKRh2xzWcVfOfOUQhVPavj9NeG/F1v9D7FkV7a+Qe2JY
	 qcjXTliYkhkJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7615882277;
	Wed, 16 Dec 2026 12:54:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8FD61372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:54:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 81BD760EDE
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:54:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SFwJieMuG15q for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:54:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DE2ED60EAF
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Y1sSoo2J
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DE2ED60EAF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:54:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1AC8340518;
 Wed, 16 Dec 2026 12:54:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 278D61F01565;
 Wed, 16 Dec 2026 12:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797425689;
 bh=qOSCLCbX/y/f+cNy5mUCh9IDcZKc6VqzMGtnJUBYmLY=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=Y1sSoo2J7XZh+qyeumW9VrgnDtMfodfJTGiZQiCwRDQf/iYsgvo66LhAMEI3ZX8JD
 CKMO5vIb84lweeqaq/Nhk1Tfh5BxTYm70yr2o49GC+n6z/nc2XrfTGtkXCix3Ycg1z
 leCADDTqw1gRfFo0IQ+wFDQos+KL/H+GiwbxHJrXM44dEONIoozxlTpzSyfzJhAxCZ
 jp0evPbMmgQ5dcRYYKiBEO1wuRJYqB0WVtwREUr36ch70qymXAN7h0pLT3FclYM+24
 ckVQb17CHsTRVdotcfFdWRtkVdNLAjUNGBJ4ugBrkUQlHumS7Ee/bAPeHQIGfk97Wp
 TH5OUmRY5Unvg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/5] net: dwc_eth_qos: support 2.5Gbps link speed
From: Sumit Garg <sumit.garg@kernel.org>
To: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
Cc: trini@konsulko.com, lukma@nabladev.com, jerome.forissier@arm.com, 
 casey.connolly@linaro.org, neil.armstrong@linaro.org, sumit.garg@kernel.org, 
 varadarajan.narayanan@oss.qualcomm.com, balaji.selvanathan@oss.qualcomm.com, 
 aswin.murugan@oss.qualcomm.com, royzah@gmail.com, 
 deepak.g10@oss.qualcomm.com, dlechner@baylibre.com, 3305708832@qq.com, 
 macpaul.lin@mediatek.com, jstephan@baylibre.com, jbx6244@gmail.com, 
 dlan@kernel.org, anshuld@ti.com, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, kelam@qti.qualcomm.com, gpotnuru@qti.qualcomm.com
In-Reply-To: <20261124090210.2560500-3-mmanikan@qti.qualcomm.com>
References: <20261124090210.2560500-1-mmanikan@qti.qualcomm.com>
 <20261124090210.2560500-3-mmanikan@qti.qualcomm.com>
Date: Wed, 16 Dec 2026 18:24:39 +0530
Message-Id: <179742567942.2855751.11474193751209305799.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1182;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=eHIyVKgwyQUzhFnvJ2xaSFfwkGyMSHY0rQalTV5vz1o=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVugQ9j5uES/dqSSdd6TwQxCjzpmfSE4sI3kd605I/X
 /uzfdLFjlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZhIqT0jw/eAZ3svlquyWP45
 KDvFbOtPXbWJRye6VDyZe03E9LDQ078M/51N5yqG/f/dY3nvlRvL2WsJr/Lu7zqVyprmek7vpHS
 DFz8A
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-24 14:32 +0530, Manikanta Mylavarapu wrote:
> From: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
> 
> The MAC port-select and fast-Ethernet speed bits use the GMII encoding
> for both 1Gbps and 2.5Gbps operation.
> 
> Handle SPEED_2500 in the generic link-adjustment path and leave the
> platform callback responsible for configuring its clocks, wrapper and
> SerDes.
> 
> Signed-off-by: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
> ---
> Changes in v3:
> - Let SPEED_2500 fall through to the SPEED_1000 GMII handling.
>

Reorder this patch later in the series after PHY support for 2.5Gbps
operation.

-Sumit

>  drivers/net/dwc_eth_qos.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/dwc_eth_qos.c b/drivers/net/dwc_eth_qos.c
> index 6f158202124..09c6c2e30e5 100644
> --- a/drivers/net/dwc_eth_qos.c
> +++ b/drivers/net/dwc_eth_qos.c
> @@ -557,6 +557,7 @@ static int eqos_adjust_link(struct udevice *dev)
>  	}
>  
>  	switch (eqos->phy->speed) {
> +	case SPEED_2500:
>  	case SPEED_1000:
>  		en_calibration = true;
>  		ret = eqos_set_gmii_speed(dev);
> -- 
> 2.34.1
> 


