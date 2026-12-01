Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57010606A332
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 04:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dOYsMhfy;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=hXlXxZxg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 17BEE80F27;
	Tue,  1 Dec 2026 04:24:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BfWGNe75e591; Tue,  1 Dec 2026 04:24:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 178E680EBA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796099081;
	b=e3eiRBt4K9Mj3c9pq7NCFp9Y/6MDBnNEB2qq4aZUaM3Lq+NHoS6uy/1d2rwq9Bk3LqNF
	 Nnox8TkdGR4k/SSyzBk/m4RmXmdGq250a7mYy/qYvyzaYuRVvEPfhLr0UriA93/TrUzqn
	 efNpCbcfC0aBjFRFvpXHVXpNHK2ii/CNEOssGHzSKGGN5pKvyYrowrf6xy+7gQYkf1OZj
	 gOhRw+R+02KzV4fDWn55MWlou7XXMm01rf7GQnYg4hXV/d3CRdnZe5RTU+1HLv/y4RkTi
	 cRDYdHIVNkQNNG/ZXFc83x/4maN7tCRLtCUMb4RqSrwqSGxqz/GIxJum9/FI8aZm3Gg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796099081;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hJig4ISUYt6xEnZclOdZojD830Co4kOnPy66PY8sY7g=;
	b=a2eMPYTL/R5QTMtbhav0mMqQOt7slh35fhMQ9Nc8Z0fREOKRleCpWjC1y3ERj81StjtQ
	 JcGgyNaorBA09t/REeFqCUa3zAFTRJTsNUrTiZV5cSOC/iVkP0UDIFZey6g8TGN76HhBD
	 8C+jd9d1T31wGgYIOZA22tCBe7VxUdzovAeK6aoEIYZvgD/qnt2HZ+2ONyGvNPFGiyMyl
	 h9q07l0jSvBgQkHo4nr23ZuU8WDQWDqX79dTM++kg0RRZXvk33Rjl3YX+lFcnp4OcXC2m
	 H/6c74g6NOH3j6cR72gPOlM2oLqzq6gWECyX5zkKhMmDPKyAlEKC++9NR9Ypwzbg3OA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=hXlXxZxg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796099081;
	bh=hJig4ISUYt6xEnZclOdZojD830Co4kOnPy66PY8sY7g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dOYsMhfyq0lNH8MaGHVuOJwwejJVLstsr/yf5hT4ExVLqf752fVmd+CztA9Nm5MGF
	 kZOHS6vVWsjEwZI+h769qHHYTDn4d9roFOWfp1/qwXjO+Dj2knrQDpQwUWBu2DDUQr
	 Cd2BqE+z9jEoyxXHuibSsYdhtnYaTH67wOq6JWuH37Ko36XH+nROIFcmBJZ9h5I2a4
	 i7GYVWsLA5yMrb0aQmZZ3QVxbd3kFxcf1xRBup29x3QjpTpl2AkyR0unQVGNbMyl8/
	 kKc5Wk9j+OALFqmz6D2/PZByx0Yf/YEN4UUs9OU+ifA/OHfHPgo22fcOaKSHQ3rzWR
	 zy9sxq2Dcu91w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 178E680EBA;
	Tue,  1 Dec 2026 04:24:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E82ACD1
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 04:24:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CDDC780EBA
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 04:24:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ky9IdtK8rFCy for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 04:24:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CE52F80E86
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2a00:f820:417:0:178:251:229:89"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:f820:417:0:178:251:229:89; helo=mx.nabladev.com;
 envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=hXlXxZxg
Received: from mx.nabladev.com (mx.nabladev.com
 [IPv6:2a00:f820:417:0:178:251:229:89])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CE52F80E86
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 04:24:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B8D2010D341; Tue, 01 Dec 2026 05:24:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796099073;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=hJig4ISUYt6xEnZclOdZojD830Co4kOnPy66PY8sY7g=;
 b=hXlXxZxgKig1CqiFVEiXmjB69OgULncvI+6kAhBLlwnH3uFngQxEwtnO2Y39706MAX5Wtr
 q5GNUCH0TEVx5odGIPQHsKLg0w7vjMrbIEDvd+CZvdNvjWZh2kwyjsjXKHqJeJToXA9QaN
 9ipU3LFx6KqFpq+wVxlQK0pt/jcSsPsTAIWIpe38vo01NW28XEAtRft/J9zUhL+ZqiYkJj
 o7d39whYR2zTRhGOsLIeddCAoi+AdpVagaDsvUCyr4psX86749tkIas1L8EL6L0Q1xNR7Y
 ZWU7KcYIh2DE5YoplRIYlNFjT40RhecQmck8zr7LB7+eQEULqftWb5QOyFZ8sg==
Message-ID: <c1adff49-e334-6364-2680-85f186b9b212@nabladev.com>
Date: Tue, 1 Dec 2026 05:24:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH] i2c: designware: report aborted reads and writes
Content-Language: en-US
To: "Terry Zhou (Synaptics)" <terryzhou05@gmail.com>,
 u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, michael.drobot@garmin.com
References: <20261123094651.151952-1-terryzhou05@gmail.com>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <20261123094651.151952-1-terryzhou05@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Terry,

On 23.11.26 10:46, Terry Zhou (Synaptics) wrote:
> Writes to an unresponsive slave can raise TX_ABRT and leave the bus idle.
> The completion path only checks STOP_DET and bus activity, so an aborted
> write can incorrectly return success. Reads wait for data until a timeout
> instead of detecting the abort.
> 
> Detect TX_ABRT in the read/write loops and after the bus becomes idle.
> Clear the abort and return -EREMOTEIO.
> 
> Signed-off-by: Michael Drobot <michael.drobot@garmin.com>
> Signed-off-by: Terry Zhou (Synaptics) <terryzhou05@gmail.com>
> ---
> Testing:
> Validated using downstream Synaptics SDK U-Boot on SL2610 RDK:
> 
> Bus 0 ran at 100 kHz. Address 0x60 had no responding device; address
> 0x43 was used to verify access to a responding device after a failure.
> 
> Without the fix:
> - Reads from 0x60 reported -EREMOTEIO via the existing DM error mapping
>    after timing out.
> - Single-byte and 4096-byte writes to 0x60 incorrectly returned success
>    with shell status 0.
> 
> With the fix:
> - Reads (with and without an offset byte), single-byte writes and
>    4096-byte writes to 0x60 reported -EREMOTEIO with shell status 1.
> - Subsequent reads from 0x43 succeeded with shell status 0.
> 
> Each test case was repeated three times with consistent results.
> 
>   drivers/i2c/designware_i2c.c | 15 ++++++++++++++-
>   1 file changed, 14 insertions(+), 1 deletion(-)


Applied to u-boot-i2c, azure build is fine:

https://dev.azure.com/hs0298/hs/_build/results?buildId=229&view=results

Thanks!

bye,
Heiko

> 
> diff --git a/drivers/i2c/designware_i2c.c b/drivers/i2c/designware_i2c.c
> index 2a4c3f8a398..9185888639e 100644
> --- a/drivers/i2c/designware_i2c.c
> +++ b/drivers/i2c/designware_i2c.c
> @@ -451,7 +451,14 @@ static int i2c_xfer_finish(struct i2c_regs *i2c_base)
>   
>   	i2c_flush_rxfifo(i2c_base);
>   
> -	return 0;
> +	/* Check after the bus is idle so a late abort cannot be missed. */
> +	if (!(readl(&i2c_base->ic_raw_intr_stat) & IC_TX_ABRT))
> +		return 0;
> +
> +	/* Clear the abort and release the controller TX FIFO. */
> +	readl(&i2c_base->ic_clr_tx_abrt);
> +
> +	return -EREMOTEIO;
>   }
>   
>   /*
> @@ -502,6 +509,9 @@ static int __dw_i2c_read(struct i2c_regs *i2c_base, u8 dev, uint addr,
>   
>   	start_time_rx = get_timer(0);
>   	while (len) {
> +		if (readl(&i2c_base->ic_raw_intr_stat) & IC_TX_ABRT)
> +			break;
> +
>   		/*
>   		 * Queue reads without waiting for each response. Reserve an RX
>   		 * FIFO slot for every outstanding command, including those whose
> @@ -572,6 +582,9 @@ static int __dw_i2c_write(struct i2c_regs *i2c_base, u8 dev, uint addr,
>   
>   	start_time_tx = get_timer(0);
>   	while (len) {
> +		if (readl(&i2c_base->ic_raw_intr_stat) & IC_TX_ABRT)
> +			break;
> +
>   		if (readl(&i2c_base->ic_status) & IC_STATUS_TFNF) {
>   			if (--len == 0) {
>   				writel(*buffer | IC_STOP,
> 
> base-commit: e578056c766d653270b14557c2a9d8daec414c17
> 

-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
