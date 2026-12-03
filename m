Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABDC606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 08:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=a8hNeFYk;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nXIYgtOK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7E2D940AA7;
	Thu,  3 Dec 2026 08:19:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tQFMwiUylQO4; Thu,  3 Dec 2026 08:19:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 676FB40AA5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796285957;
	b=plrzjYU0lowVbcEu+TF/vVy3pXtIvQxuHnbZQkALKR8xQK7I2a+qdicGtg2mmH3lWF1v
	 auBBl0NrsNXxWwF3mq6wJ7a5DKxOGlpLgbsY6EjpIJOLDtKPTK3wYfBrdmlIjqRtN2KFn
	 O1VvI1kp4HOlUQA9XPweypK4B19Eu4VFIMucUpdWQOIrQuJ4fIon0WgyBJI8XC7Ww2608
	 ISxliPbV/JTbp75xHxOpIiKFOjJC7oY3u0JMxPs34XlJyqiDuvFCdimRkD/bFb2CmstDR
	 3w/Kx6Us8+fPila0q5VaKED5R4pD4IUhoHCiaeNXIcPoFjdUGyM/U+l+WsVtkBeXpHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796285957;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Reply-To:Errors-To;
	bh=23rfs9owxF+rRrrCQ+Zo4Ed+ub92pqfo9VaCP0Coc6U=;
	b=Um0LcCdbG06zPZNLj5E0Vnzj7UqXwtDyEdOs+niIxjc0kJ9zponYdbf6Vk3NqSus9AC/
	 8BoeWYJgGXXmQHltUG0emWT93inJZs5ab3+FnWCCAJHbooUfw9pf891yjlqPTTqLwTgb8
	 AWwRUi1gQFj7SWEDtlqRQY8uUFPjidSb87KczPKFJ5xsnb0cpp1bc5sB4bNEat9giHvkD
	 rkYIVKNf3Z15jJdQtVyAwmspH/7UVaZJR9mk/5NlUbLaEFdlekhbaDjmCaXDiuYvUGdzC
	 U/W1XolGFHl5F8MGr3Cj3HT7wDys0MArmi2CjzlkCIf1XTB8rrVA6mF07qXYcUdDMIA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796285957;
	bh=23rfs9owxF+rRrrCQ+Zo4Ed+ub92pqfo9VaCP0Coc6U=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=a8hNeFYkiMKdwWZf13/C+eGKS53DgA6+TbJb20LFRZnRQ4EsT5q1eOjxK4WNUgOjO
	 q88r/yUHksRCcIe32idmyCtOQ7zG4y2BvK2X9Qdn+ytnTlO+QUaZ0CujrpFznd+Ybt
	 1Ac6x1iDedUb4bkFKqKaZ2hV6pfM1gcZM6af5u6EzxV5QRfbHL7LyvfdoMCgrHnrBO
	 hhdrOmdnnF45GS97+DI6MITFB1QcFSzNgooDE2N1i/7dv0jFEV7LWsU/KJZ2f3doJt
	 DduKv415XQQSV4Ebss7aUl4ufO2xeuHnz/+D1TiZA2buDhT70uGf0bAyMSnSrMvcQI
	 vPPzzP6ltRhxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 676FB40AA5;
	Thu,  3 Dec 2026 08:19:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B159233E
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:19:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AF40F8605D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:19:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RyZNzZwxm_oy for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 08:19:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7256E85FEF
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=nXIYgtOK
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7256E85FEF
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:19:14 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bb606491faso71442165e9.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 00:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796285952; x=1796890752;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=23rfs9owxF+rRrrCQ+Zo4Ed+ub92pqfo9VaCP0Coc6U=;
 b=nXIYgtOK3QmE+yf1ZjpEEoIqOkUr7uFtaobmIqpse8ZSo5jzOpS4CrMusR5V2XElaW
 al6EMDhCFkHg6tTVAqbsH94aZ1xFNtI6Bn3jzQ42R7mMxkmgvNVfNdaq0N8+4uwd/D2A
 gj8f9EAXYEdNYMDJ68HC25iiWqxk6kiH7gY8VnQtGcHXn/JRe1jIRCCVOoNtQxhJMORr
 9qNHAbcAZ40Mtt1LWEeR/QPv+zzovhkqg6xHOg17VLLiLLPajcEEms6UT432klz6XDCU
 72pdK81rsPU+9RO6zIMl3Rqx7opow4rq2jOMMu1WTdoDw60UeKMpVzHpw+jU9zeMu5SD
 CK3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796285952; x=1796890752;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=23rfs9owxF+rRrrCQ+Zo4Ed+ub92pqfo9VaCP0Coc6U=;
 b=BR2wDKLygWJM6yp0AJseRXN/i3ACeTUZzBOcWdIK7ntI0GmgIY0951WYIazF7gSB3d
 AZehNwq0ZV0wWQRRJLBkEx3ZI6lsqb641GmJ6vjNDN6l5groQNvvilcEdZCpJsq0BVvH
 kE23EvEOXKktsZPojdwy8cFC7FiRQPzRVqUcFFkUiZ94DrPAUbS29c9kqjh1N778Tf8Y
 EDhAqhUeensHl0fbBmRcSmYIT3KmNLNB+pa4iInCUJBtQJ86FN0HFwhJ8RSW2/FPhzZx
 xgGK/HiP4/DSDHdz0anK2XJCklGQIDHSJP0NPcKBb9oMOwPcAjeVHdE6Bd/ldbRykWb2
 gNvw==
X-Forwarded-Encrypted: i=1;
 AL+hErFkN47Ry/TCMyoJDdypANYaxBmNGE/eiuWFwZxH+Zkf+kC+C7G3+N7FGZ9OAEXDK89qGH3aBsY=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/uHayuTwkw30u0c2SPhEFouAr6I8GNCeQdEr4itJkyYWh88Bwb
 3E+/p3riqRKm9tRGOs2+oi4G7dFsshl4pJKuB4f76qhiRdRLk5zqSLAWPFzuLWfAXms=
X-Gm-Gg: AZFdTZebruqAwa/qFz2YHSyu70eQS1dOcbrfQCT+PvtYdZuhGftrXOTxgb3CG4ckMGZ
 4SiFbi02WXfXy2bMTIg0CtWaVnmZE8GU9QgUWP2xOrGZHze4Ea5z2mb1vJgNNVxAeh8+NCLJJg2
 jvZEdB15LWlGkRDH7YWIUxO9m7F1HwwOiS+MxzaEMIgeCbIEnJmHqSJxpbz+u4CV2bh1jvRNyhd
 34koZsQZ5StCHTvq/hkMqRXXHMH+rfO1dx6sV1bP95SITj5CoNPO1OQxUmyE1DAsowp/4qaNNe1
 6Zc6R2yydsWbW7gv6cHmeJHZj9wqCncP7Hs2xV/6TuRnCGq8enaidh5u2zvOGduFBVDNi1jlNyi
 yhocds54LR6sd/RIf7yKuICl3es6emtKA9GYWHkhKeuJ1uREkfiXueQvqJbVb9jY5cpB7Wm70xk
 bEm0qxXIAzfmQT5I1PFOV9bsBkMC2wq2blYF+k1jcrCc/JhlQ+/Z70Wo0jn6PfacK8AjzzLMP/w
 pc/ir6z23AForQQeMP2x4fh0rbSsrKzl5+1AGZja0DOm2o0+j5bjEyva6VrWwGup3+F+p+pvPA+
 LeSJKiWAj+OEYiaDWSrBEKMa56uOcYYaQygtMTfTCR93Fz/hCVkmFjOR7JIXtshoFQrhFv4SMQO
 +8Tw3Rwdw
X-Received: by 2002:a05:600d:18:b0:4bb:be79:2d with SMTP id
 5b1f17b1804b1-4bbbe79011fmr269697835e9.12.1796285952198; 
 Thu, 03 Dec 2026 00:19:12 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0066657sm44084895e9.11.2026.12.03.00.19.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 00:19:11 -0800 (PST)
Message-ID: <9a2956e4-3820-4c36-ab16-6782ed9ad1db@linaro.org>
Date: Thu, 3 Dec 2026 09:19:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v3 0/5] ufs: Add UFSHCI 4.0 Multi-Circular Queue (MCQ)
 support
To: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>,
 u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>, =?UTF-8?Q?=C5=81ukasz_Majewski?=
 <lukma@nabladev.com>, Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Federico Amedeo Izzo <federico@izzo.pro>, Johan Jonker <jbx6244@gmail.com>
References: <20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 14:27, Bhaskar Valaboju wrote:
> This series adds UFSHCI 4.0 Multi-Circular Queue (MCQ) support to the
> U-Boot UFS core driver, with a Qualcomm host-controller implementation
> as the first consumer.
> 
> MCQ replaces the legacy Single Doorbell (SDB) transfer-request path
> with a per-queue submission/completion ring pair. This series adds a
> single SQ/CQ pair (queue index 0) driven with a strict submit-then-poll
> sequence, since U-Boot only ever has one command outstanding at a time
> - there is no need for multiple queues, an outstanding-request
> registry, or interrupts.
> 
> As in Linux, MCQ is used when the controller advertises it in its
> capabilities register and the vendor glue can locate the MCQ register
> banks. For Qualcomm, that is the "mcq" reg region of the existing
> qcom,sm8650-ufshc binding. Every other controller, or a Qualcomm
> controller whose DT has no "mcq" region, keeps using the legacy SDB
> path. The MCQ path is built with CONFIG_UFS_MCQ, which UFS_QCOM
> implies.
> 
> Patch 1 is a standalone fix found while testing: ufs_scsi_exec() now
> returns the error from ufshcd_send_command() instead of decoding the
> response of a command that failed.
> 
> Testing:
> 
> Each patch builds standalone against upstream main with
> qcom_defconfig (ARCH=arm64, aarch64-linux-gnu-), with and without
> CONFIG_UFS_MCQ=y.
> 
> Tested on the Qualcomm Nord SoC with CONFIG_UFS_MCQ=y; its UFS
> controller is MCQ-capable and its DT describes the "mcq" reg region:
> live I/O over the MCQ path, and the SDB path when MCQ is not
> available.

Before merging, could you test it on older non-MCQ platforms and older MCQ
capable platforms ?

> 
> Nord support is not in upstream U-Boot yet. Testing was done with the
> Nord enablement series (v4) applied on top:
> https://lore.kernel.org/u-boot/20261105182614.2405482-1-aswin.murugan@oss.qualcomm.com/
> This series does not depend on it and applies to upstream main on its
> own.
> 
> Changes in v3:
> - Define struct cq_entry in patch 2, where struct ufs_hba first uses
>    it, instead of in patch 3 (Neil)
> - ufshcd_memory_alloc(): return ufshcd_mcq_alloc() directly (Neil)
> - ufshcd_mcq_init(): drop the redundant mcq_enabled = false; the
>    uclass priv data is already zeroed (Neil)
> - Add Neil's Reviewed-by tags to patches 1 and 5
> 
> Changes in v2:
> - Drop the U-Boot-specific "enable-mcq" property and its binding doc;
>    detect MCQ as Linux does (capability bit plus the vendor's MCQ
>    resources) and follow the Linux bindings (Neil)
> - qcom: read QCFGPTR from MCQCAP and take the Operation/Runtime banks
>    from the "mcq" reg region; return -EOPNOTSUPP without it, so MCQ is
>    only used on controllers that describe it (Neil)
> - Free mcq_sqe_base on the error path (Neil)
> - Poll UFSHCD_ERROR_MASK during MCQ completion like the SDB path,
>    reset the OCS before each command, and stop the queue after a
>    timeout or fatal error instead of letting SQ and CQ go out of sync
> - Add CONFIG_UFS_MCQ, implied by UFS_QCOM
> - New patch 1: check the ufshcd_send_command() result in
>    ufs_scsi_exec()
> 
> Link to v1: https://lore.kernel.org/u-boot/20261129-ufs-mcq-v1-0-1a9552f4993e@oss.qualcomm.com/
> Link to v2 review: https://lore.kernel.org/u-boot/a445cb3e-a1d1-4244-a878-8ff670c3056f@linaro.org/
> 
> Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
> ---
> Bhaskar Valaboju (5):
>        ufs: check ufshcd_send_command() result in ufs_scsi_exec()
>        ufs: core: add MCQ state to struct ufs_hba and vendor hook
>        ufs: add UFSHCI 4.0 Multi-Circular Queue (MCQ) driver
>        ufs: core: wire MCQ into probe, operational setup, and command path
>        ufs: qcom: implement MCQ resource configuration for UFSHCI 4.0
> 
>   drivers/ufs/Kconfig      |  11 +++
>   drivers/ufs/Makefile     |   1 +
>   drivers/ufs/ufs-qcom.c   |  31 +++++++
>   drivers/ufs/ufs-qcom.h   |  10 +++
>   drivers/ufs/ufs-uclass.c |  84 ++++++++++++++++---
>   drivers/ufs/ufs.h        |  39 +++++++++
>   drivers/ufs/ufshcd-mcq.c | 210 +++++++++++++++++++++++++++++++++++++++++++++++
>   drivers/ufs/ufshcd-mcq.h |  52 ++++++++++++
>   drivers/ufs/ufshci.h     |  47 +++++++++++
>   9 files changed, 475 insertions(+), 10 deletions(-)
> ---
> base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
> change-id: 20261126-ufs-mcq-29a936b4869f
> 
> Best regards,
> --
> Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>

