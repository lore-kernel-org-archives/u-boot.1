Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D49606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BrLOjrmF;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kR9vLIyu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 86EFA82281;
	Wed, 16 Dec 2026 15:00:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y3bPpxMaHFsK; Wed, 16 Dec 2026 15:00:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9CB7382288
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797433200;
	b=Apnl5nxPheWWCO6FmZI4NKsKQ28O09aLBMF6jZS0hXZAJwtvXb0/5BWeNJa7LEGyprfF
	 nQYKid86OE9irhgu6yRHOJ7JWcJRQ3Q+IPBiNv5HOJHRvQ4x6quTTSjPRA7f7oNWpRT++
	 rFhmyk6ZzXZXaqkkvXLaVgBvE0K0pnHOBeU6hxjhBQW+Ohk6t12+/epCL/MBzl9esS+As
	 /vD19S/yxjnyhkIFkdEb/64kbmmkOBqE3KZC7Ufb5U29wDpUkRcUB8bNpqAc/OCAujecW
	 HlZgf5AQks93EFdMIj/6ja+/KnAmaoK79xpKBx+avwVBfxl2iMfb4cH6RHlwLSBzBLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797433200;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=h2DGTht9HGRxGDjRB/IiHw21Sc5ZPMXo7wdFupvuWhc=;
	b=Mt4f4ZjcbVftyBAhpuvApfS/eflUSfdz730bz2UZSWE4D2b3Cd3bvcsNcERpW6aVrwaD
	 uqLaNUN49d0s91uX67U+u32KyW8uKTIDdHr55iwKFCzOAvvc1S2+B08HtX4wwB5GSeGvx
	 hRB2/94bjoM1qMXOxzwCq+jZYEFDhTdF/9bO/gwralQneK3X+vOIgiM6KBkc2WVykX+3a
	 yWSUuWV+pmQK5zItBmkOWcA852YCyf81+6OhOgOZpPkk+66JUw0benDNQg3SGYyr6+5wr
	 u8wJu9LUjkrKzIpX2tTm+Nnn7Tt2zpJ58ZMtq+2gWOgUZoDiMOlVM86fNaOios8xhlw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797433200;
	bh=h2DGTht9HGRxGDjRB/IiHw21Sc5ZPMXo7wdFupvuWhc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BrLOjrmFhVa/l8W2gqZoE77AsZMRO5UU5o8lMd9A76VcLm8l78z6XgM5JiAvcKH7P
	 08uEn6Q25lwgrQCXRkyx++VSHmpxjOIZhSJi/tOgzrcRQHYZvudpKZi9uXSUI13zNc
	 PELxVRR5Q2zUjdcHlP2Zn3GSpH+Mr/iuyR0MR9VXi4fMPiT7TPRYXzYrrhRWh86T5E
	 mYjC6XQsmKkn7DYjCB30nZ7+s+ap02O8gJho5bxBDx0ZvjZzw7vsMlgmxiz8ma/4K6
	 yOUd384dP3Wtj/L3rcVcUolASL3iqXMYcfhYkeF2dyFf+hBkbZ15+ISy90ma2ztDqG
	 1XkZn0A3PeUcA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9CB7382288;
	Wed, 16 Dec 2026 14:59:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 85FFB2FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:59:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6C53360AAD
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:59:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GWboeHeFfIit for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:59:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3572C608B7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=kR9vLIyu
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3572C608B7
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:59:54 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so19768735e9.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 06:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797433193; x=1798037993;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h2DGTht9HGRxGDjRB/IiHw21Sc5ZPMXo7wdFupvuWhc=;
 b=kR9vLIyukpGXI9qsi6/pWZE3WH1KiKqdxuxxR75k8gg1JSYBnEfgcb4UA/Js8smbRh
 +TUz0Lo0uZtVPqr1qkhwWXoq7VN1gzVaT0ThgQtWR9sPwhuni2Odl9ELkqkZgc5xjNZD
 EhQGrNHSSFh+CbRR8Wm8/wiyN65Z6pJC3uJlHavqb5gvK+viIEi2LiT1qRVUFFmzUVoE
 66ELhjiEVwYQ6Z1p5DHVMO2KU/4BQ9nc4F4GiXM7IiiC9fQm/bOs3/5m1f6u2Sz7lfmg
 awe60WpWvBlPnuXc5aMlP1DgKJWstPJT4aKl9iv7k5aqTqYssRfb3qIKYbYF1yu/lDwP
 BOXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797433193; x=1798037993;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=h2DGTht9HGRxGDjRB/IiHw21Sc5ZPMXo7wdFupvuWhc=;
 b=GqO9o8IWuEsow6aesHqN7Fvoip1SS7FaCQli8CEzg+23HsJkjXmTAlF9hMx5zprUzF
 8ODij3nGpUYCRHEkzVwYDML/3A6LKyfRDJ5fAjL2OfOIMs4tPYU3sBaB0+gHVL3GMyg7
 TZxNfbSKou/qTsc5HK5mLsCb0lWD5/yJa/2+Go/3LEXUiYdXHsJGQZKDrTN6x7ne03g2
 5pb9+XJNTlVr/XRRdxGdYp7jIz4ieCa7CGygnS5toI7jpgmNXYlF+TBZIxIiWVBUgqZx
 EFTdG8QzM4u/38IF/b3Y3W0OxLHpz00Ub+19zibL6hdlJwrNtOvhBgAmMda92e1LW2/8
 9DUw==
X-Gm-Message-State: AB4q+uHLbnVuJa9bAArdYfr9PlcghP25uKXB8kVaXfSFJ1rfmz1JzZu2
 ZGWjJrgp4ygFnwQlMOILUgq9NaEHYBYtp3rxzchX/ABrB7huvisdmZCNGYTHqK6mJWSiSgjY9r8
 CxA0P
X-Gm-Gg: AZFdTZeRqD+1VVn8cVphuR+1bYBtExG2yzY7F72+OCloMRhrrqg8k7QA9l5B0an6C5x
 7+AAnzObHhFkhdu5dLicbSqrVea6Z5CTMmuz/PDYOw/mXYa0mt6LQi0dwgdrT6CGFjhNHXlud7w
 BtyMRoJrqka1tI+6+7lnKj/wgSO+PYGyzK11LE9oz9mY+nBPX0EeJ/45qapdtoBmqPHepdEb0Oi
 CX8sn6zIzlXKPVJcMHosVP+9KwzjfmGMRnnPmI7XSSbZcxWQ6Ii0HFcdDblwMDlJEzh+TXFIj/1
 /sUmJkxUVPxAJgvvP+AA7b/GiA2pRiY9PViQ3RkLTcB5SEXD19Nir1yoIWGLpoCq1M4sFjV4K6m
 uVWBuf6x7oYeqn6MmoZPLh9OA8PPFkfRnUorbR2Yq0bCWVo8s9zAjVdENzEX6ufNj0YOo8rcDJr
 qh0IqpxFCFfjbFANRnmp5wU7xXLgvtIgkveWAXhudygmn3rK9JmRIK7PgtzK8IAilzRGpSZlwI2
 reZfARdr4xJ4fB26BGP8RPR4hcOBL48jr8+xBW/Vw10/69A0IpfwURKKWyS9z4GawL1dNWv+7UI
 08j7WO38fU4fMvF1FpvLQfwfdLJGRqVAVym+bOSzOanzNfRssFmLBY2yR+68sUf00Or81SXjmwY
 xhrhqkQJKtXhJhp57
X-Received: by 2002:a05:600c:3492:b0:4bc:309e:7353 with SMTP id
 5b1f17b1804b1-4bd93cb7110mr50555115e9.8.1797433192180; 
 Wed, 16 Dec 2026 06:59:52 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc1d61sm113169585e9.7.2026.12.16.06.59.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 06:59:51 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>, 
 David Lechner <dlechner@baylibre.com>
Cc: u-boot@lists.u-boot-project.org
In-Reply-To: <20261202-ufs-watchdog-v1-1-05437511f23e@baylibre.com>
References: <20261202-ufs-watchdog-v1-1-05437511f23e@baylibre.com>
Subject: Re: [PATCH] ufs: service the watchdog while waiting for a command
Message-Id: <179743319165.2383476.16690303750767967881.b4-ty@b4>
Date: Wed, 16 Dec 2026 15:59:51 +0100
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wed, 02 Dec 2026 17:55:08 -0600, David Lechner wrote:
> Call schedule() while polling for a transfer request to complete, so
> that the watchdog keeps being serviced during long reads and writes.
> 
> Nothing else on the path from the block layer to the UFS host calls it,
> so a write of a few hundred MiB, such as a disk image flashed by
> fastboot, runs into the watchdog timeout and resets the board.
> 
> [...]

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-ufs (u-boot-ufs-next)

[1/1] ufs: service the watchdog while waiting for a command
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-ufs/-/commit/6b3f4a811cb86ce154eccf2a979b41ffde74044d

-- 
Neil

